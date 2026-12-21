-- WoWTranslate_API.lua
-- DLL communication via UnitXP interface
-- Handles async translation requests and polling
-- v0.13: Removed credit tracking; Translate() now accepts fromLang parameter

WoWTranslate_API = {}

-- Internal state
local pendingRequests = {}
local pendingTexts = {}   -- text -> requestId; deduplicates identical in-flight requests
local dllAvailable = false
local requestCounter = 0
local pollFrame = nil
local pollActive = false
local activePendingCount = 0
local healthCheckElapsed = 0
local HEALTH_CHECK_INTERVAL = 60  -- Re-ping DLL every 60s; wakes HTTP client after alt-tab
local lastCallbackError = nil     -- last error captured from a pcall'd callback

-- Backoff state: tracks consecutive "API error" responses (the error the DLL
-- returns when Google's response body can't be parsed — the most common cause is
-- a 429 rate-limit page that contains no [[[...]] translation array).
-- "network error" and "timeout" are NOT counted — they are transient and shouldn't
-- suppress future requests.  Three consecutive API errors trigger a backoff.
local consecutiveApiErrors = 0
local rateLimitedUntil     = 0    -- GetTime() timestamp; 0 = not limited
local rateLimitBackoff     = 15   -- current backoff seconds (doubles on each hit, cap 300)
local BACKOFF_TRIGGER      = 3    -- how many consecutive API errors before backing off

-- Constants
local POLL_INTERVAL = 0.1   -- Poll every 100ms
local REQUEST_TIMEOUT = 30  -- Timeout requests after 30 seconds
local MAX_PENDING = 4        -- Max concurrent DLL requests; prevents queue overflow

-- ============================================================================
-- LUA 5.0 COMPATIBILITY
-- ============================================================================
-- strsplit is not available in WoW 1.12, implement it
local function strsplit(delimiter, text, limit)
    if not text then return nil end
    if not delimiter or delimiter == "" then return text end

    local result = {}
    local count = 0
    local start = 1
    local delimStart, delimEnd = string.find(text, delimiter, start, true)

    while delimStart do
        count = count + 1
        if limit and count >= limit then
            break
        end
        table.insert(result, string.sub(text, start, delimStart - 1))
        start = delimEnd + 1
        delimStart, delimEnd = string.find(text, delimiter, start, true)
    end

    table.insert(result, string.sub(text, start))
    return unpack(result)
end

-- ============================================================================
-- DLL STATUS FUNCTIONS
-- ============================================================================

-- Check if DLL is loaded and responding
function WoWTranslate_API.CheckDLL()
    if UnitXP then
        local success, result = pcall(UnitXP, "WoWTranslate", "ping")
        if success and result == "pong" then
            dllAvailable = true
            return true
        end
    end
    dllAvailable = false
    return false
end

-- Get DLL status
function WoWTranslate_API.IsAvailable()
    return dllAvailable
end

-- ============================================================================
-- DEMAND-BASED POLLING HELPERS
-- ============================================================================

-- Called when a new request is queued
local function OnRequestQueued()
    activePendingCount = activePendingCount + 1
    if not pollActive then
        WoWTranslate_API.StartPolling()
    end
end

-- Called when a request completes or times out
local function OnRequestCompleted()
    activePendingCount = activePendingCount - 1
    if activePendingCount <= 0 then
        activePendingCount = 0
        WoWTranslate_API.StopPolling()
    end
end

-- ============================================================================
-- TRANSLATION FUNCTIONS
-- ============================================================================

local PRIORITY_RANK = { LOW = 1, NORMAL = 2, HIGH = 3 }
local scopeGenerations = {}

-- Cancel all pending callbacks registered under a given scopeId (e.g. when a spoke closes its UI).
-- Does not cancel the shared DLL request itself, so other active addons still receive the translation.
function WoWTranslate_API.CancelScope(scopeId)
    if not scopeId then return end
    scopeGenerations[scopeId] = (scopeGenerations[scopeId] or 0) + 1
end

local function WrapScopedCallback(cb, scopeId)
    if not cb or not scopeId then return cb end
    local gen = scopeGenerations[scopeId] or 0
    return function(translation, err)
        if (scopeGenerations[scopeId] or 0) ~= gen then return end
        cb(translation, err)
    end
end

-- Request an async translation
-- callback(translation, error) will be called when complete
-- priority (optional): "HIGH" | "NORMAL" (default) | "LOW"
-- "LOW" background callers (LFT, DBB, Meeting) leave 1 slot reserved for live player chat.
-- scopeId (optional): spoke tag for bulk callback cancellation via WoWTranslate_API.CancelScope(scopeId).
function WoWTranslate_API.Translate(text, callback, fromLang, priority, scopeId)
    if not dllAvailable then
        if callback then
            callback(nil, "DLL not available")
        end
        return false, "dll_unavailable"
    end

    if not text or text == "" then
        if callback then
            callback(nil, "Empty text")
        end
        return false, "empty"
    end

    fromLang = fromLang or "zh"
    priority = priority or "NORMAL"
    local wrappedCb = WrapScopedCallback(callback, scopeId)
    local toLang = WoWTranslateDB and WoWTranslateDB.incomingToLang or "en"
    local dedupKey = fromLang .. "\2" .. toLang .. "\2" .. text

    -- Deduplicate BEFORE checking queue capacity: attaching a callback to an already
    -- in-flight request for the same (fromLang, toLang, text) costs 0 DLL slots.
    -- Hub v3.1: promote priority if a higher-priority caller attaches to a lower-priority request.
    local existingId = pendingTexts[dedupKey]
    if existingId then
        local existingReq = pendingRequests[existingId]
        if existingReq then
            if (PRIORITY_RANK[priority] or 2) > (PRIORITY_RANK[existingReq.priority] or 2) then
                existingReq.priority = priority
            end
            if wrappedCb then
                if existingReq.callback ~= wrappedCb then
                    if not existingReq.extraCallbacks then
                        existingReq.extraCallbacks = { wrappedCb }
                    else
                        local dup = false
                        for i = 1, table.getn(existingReq.extraCallbacks) do
                            if existingReq.extraCallbacks[i] == wrappedCb then
                                dup = true
                                break
                            end
                        end
                        if not dup then
                            table.insert(existingReq.extraCallbacks, wrappedCb)
                        end
                    end
                end
                return true, "dedup_attached"
            end
        end
        return false, "dedup"
    end

    -- Silently skip when the DLL queue is already full (or reserved for higher priority).
    -- Excess requests would be dropped by the DLL internally, leaving Lua-side
    -- pendingRequests entries that only time out after 30s, degrading the DLL state.
    local maxForPriority = (priority == "LOW" and MAX_PENDING > 1) and (MAX_PENDING - 1) or MAX_PENDING
    if activePendingCount >= maxForPriority then
        return false, (priority == "LOW" and activePendingCount < MAX_PENDING) and "queue_reserved" or "queue_full"
    end

    -- Silently skip during API error backoff window.
    if GetTime() < rateLimitedUntil then
        return false, "rate_limited"
    end

    -- Generate unique request ID
    requestCounter = requestCounter + 1
    local requestId = tostring(requestCounter)

    -- Store pending request
    pendingRequests[requestId] = {
        callback = wrappedCb,
        text = text,
        dedupKey = dedupKey,
        priority = priority,
        timestamp = GetTime(),
        isOutgoing = false
    }
    pendingTexts[dedupKey] = requestId

    -- Send request to DLL with caller-detected source language
    local success, err = pcall(UnitXP, "WoWTranslate", "translate_async", requestId, text, fromLang, toLang)

    if not success then
        pendingRequests[requestId] = nil
        pendingTexts[dedupKey] = nil
        if callback then
            callback(nil, "DLL call failed: " .. tostring(err))
        end
        return false, "dll_error"
    end

    OnRequestQueued()
    return true, requestId
end

-- ============================================================================
-- POLLING SYSTEM
-- ============================================================================

-- Split a DLL result "requestId|translation|error".
-- The translation may itself contain "|" (for example "WTS | 100g"), but the error text
-- never does, so the error is whatever follows the LAST pipe.
-- (Splitting at the second pipe cut such translations short and turned the rest into an error.)
local function ParseResult(result)
    local firstPipe = string.find(result, "|", 1, true)
    if not firstPipe then return nil end
    local lastPipe = nil
    local pos = firstPipe
    while true do
        local p = string.find(result, "|", pos + 1, true)
        if not p then break end
        lastPipe = p
        pos = p
    end
    local requestId = string.sub(result, 1, firstPipe - 1)
    if lastPipe then
        return requestId, string.sub(result, firstPipe + 1, lastPipe - 1), string.sub(result, lastPipe + 1)
    end
    return requestId, string.sub(result, firstPipe + 1), ""
end

-- Poll DLL for completed translations (drain up to MAX_PENDING results per tick)
local function PollTranslations()
    if dllAvailable then
        for _ = 1, MAX_PENDING do
            local success, result = pcall(UnitXP, "WoWTranslate", "poll")

            if not success then
                -- UnitXP call itself threw — DLL is gone or broken; fall through to timeout cleanup
                dllAvailable = false
                break
            end

            if not result or result == "" then
                break
            end

            -- Parse result format: "requestId|translation|error"
            local requestId, translation, err = ParseResult(result)
            if requestId and pendingRequests[requestId] then
                local req = pendingRequests[requestId]
                pendingRequests[requestId] = nil
                if not req.isOutgoing and req.dedupKey then
                    pendingTexts[req.dedupKey] = nil
                end
                OnRequestCompleted()

                local hasErr = (err and err ~= "")
                if hasErr then
                    if err == "rate limited" then
                        -- DLL confirmed HTTP 429: back off immediately on first hit.
                        rateLimitedUntil     = GetTime() + rateLimitBackoff
                        rateLimitBackoff     = math.min(rateLimitBackoff * 2, 300)
                        consecutiveApiErrors = 0
                    elseif err == "API error" then
                        -- Generic parse failure: could be an undetected rate-limit
                        -- variant or a content-policy block.  Back off after
                        -- BACKOFF_TRIGGER consecutive hits as a safety net.
                        consecutiveApiErrors = consecutiveApiErrors + 1
                        if consecutiveApiErrors >= BACKOFF_TRIGGER then
                            rateLimitedUntil     = GetTime() + rateLimitBackoff
                            rateLimitBackoff     = math.min(rateLimitBackoff * 2, 300)
                            consecutiveApiErrors = 0
                        end
                    else
                        -- "network error", "timeout", etc. — transient, don't count.
                        consecutiveApiErrors = 0
                    end
                else
                    -- Successful response: reset everything.
                    consecutiveApiErrors = 0
                    rateLimitBackoff     = 15
                    -- Google Translate sometimes inserts a space after an apostrophe
                    -- when translating from languages that have no contractions (e.g. Chinese),
                    -- producing "doesn' t" or "won'  t".  Strip the extra space(s).
                    translation = string.gsub(translation, "'%s+(%a)", "'%1")
                    -- Decode any literal JSON Unicode escapes if leaked by MT/DLL
                    if string.find(translation, "\\u", 1, true) then
                        translation = string.gsub(translation, "\\u003d", "=")
                        translation = string.gsub(translation, "\\u003c", "<")
                        translation = string.gsub(translation, "\\u003e", ">")
                        translation = string.gsub(translation, "\\u0026", "&")
                        translation = string.gsub(translation, "\\u0027", "'")
                        translation = string.gsub(translation, "\\u200[bBcCdD]", "")
                    end
                end

                if req.callback then
                    local _cbOk, _cbErr
                    if hasErr then
                        _cbOk, _cbErr = pcall(req.callback, nil, err)
                    else
                        _cbOk, _cbErr = pcall(req.callback, translation, nil)
                    end
                    if not _cbOk then
                        lastCallbackError = tostring(_cbErr)
                    end
                end
                if req.extraCallbacks then
                    for ci = 1, table.getn(req.extraCallbacks) do
                        local _cbOk, _cbErr
                        if hasErr then
                            _cbOk, _cbErr = pcall(req.extraCallbacks[ci], nil, err)
                        else
                            _cbOk, _cbErr = pcall(req.extraCallbacks[ci], translation, nil)
                        end
                        if not _cbOk then
                            lastCallbackError = tostring(_cbErr)
                        end
                    end
                end
            end
        end
    end

    -- Cleanup timed-out requests (collect callbacks before invoking so callbacks
    -- that enqueue new requests never mutate pendingRequests during pairs())
    local now = GetTime()
    local timedOutCallbacks = nil
    for id, req in pairs(pendingRequests) do
        if now - req.timestamp > REQUEST_TIMEOUT then
            pendingRequests[id] = nil
            if not req.isOutgoing and req.dedupKey then
                pendingTexts[req.dedupKey] = nil
            end
            OnRequestCompleted()
            if req.callback then
                if not timedOutCallbacks then timedOutCallbacks = {} end
                table.insert(timedOutCallbacks, req.callback)
            end
            if req.extraCallbacks then
                if not timedOutCallbacks then timedOutCallbacks = {} end
                for ci = 1, table.getn(req.extraCallbacks) do
                    table.insert(timedOutCallbacks, req.extraCallbacks[ci])
                end
            end
        end
    end
    if timedOutCallbacks then
        for i = 1, table.getn(timedOutCallbacks) do
            local _cbOk, _cbErr = pcall(timedOutCallbacks[i], nil, "Request timed out")
            if not _cbOk then
                lastCallbackError = tostring(_cbErr)
            end
        end
    end
end

-- Start the polling frame (reuse single persistent frame to avoid C++ Frame leaks)
local pollElapsed = 0
local function PollOnUpdate()
    pollElapsed = pollElapsed + arg1
    if pollElapsed >= POLL_INTERVAL then
        pollElapsed = 0
        PollTranslations()
    end
end

function WoWTranslate_API.StartPolling()
    if pollActive then return end
    if not pollFrame then
        pollFrame = CreateFrame("Frame")
    end
    pollElapsed = 0
    pollActive = true
    pollFrame:SetScript("OnUpdate", PollOnUpdate)
end

-- Stop the polling frame
function WoWTranslate_API.StopPolling()
    if pollFrame and pollActive then
        pollFrame:SetScript("OnUpdate", nil)
    end
    pollActive = false
end

-- Passive health check: re-ping DLL every 60s so we detect silent failure and
-- keep the DLL's HTTP connection warm (prevents alt-tab stall).
-- ClassicAPI fast-path: C_Timer.NewTicker (0 Lua OnUpdate calls per frame).
if type(C_Timer) == "table" and type(C_Timer.NewTicker) == "function" then
    C_Timer.NewTicker(HEALTH_CHECK_INTERVAL, function()
        WoWTranslate_API.CheckDLL() -- always; restores dllAvailable if DLL recovers
    end)
else
    local healthCheckFrame = CreateFrame("Frame")
    healthCheckFrame:SetScript("OnUpdate", function()
        healthCheckElapsed = healthCheckElapsed + arg1
        if healthCheckElapsed >= HEALTH_CHECK_INTERVAL then
            healthCheckElapsed = 0
            WoWTranslate_API.CheckDLL() -- always; restores dllAvailable if DLL recovers
        end
    end)
end

-- ============================================================================
-- OUTGOING TRANSLATION (English -> Chinese)
-- ============================================================================

-- Request an async outgoing translation (en -> zh)
-- callback(translation, error) will be called when complete
function WoWTranslate_API.TranslateOutgoing(text, callback)
    if not dllAvailable then
        if callback then
            callback(nil, "DLL not available")
        end
        return false
    end

    if not text or text == "" then
        if callback then
            callback(nil, "Empty text")
        end
        return false
    end

    if activePendingCount >= MAX_PENDING then
        if callback then callback(nil, "Queue full, try again shortly") end
        return false
    end

    if GetTime() < rateLimitedUntil then
        if callback then callback(nil, "Rate limited, try again shortly") end
        return false
    end

    -- Generate unique request ID with "out_" prefix to distinguish from incoming
    requestCounter = requestCounter + 1
    local requestId = "out_" .. tostring(requestCounter)

    -- Store pending request
    pendingRequests[requestId] = {
        callback = callback,
        text = text,
        timestamp = GetTime(),
        isOutgoing = true
    }

    -- Send request to DLL with configurable language direction
    local fromLang = WoWTranslateDB and WoWTranslateDB.outgoingFromLang or "en"
    local toLang = WoWTranslateDB and WoWTranslateDB.outgoingToLang or "zh"
    local success, err = pcall(UnitXP, "WoWTranslate", "translate_async", requestId, text, fromLang, toLang)

    if not success then
        pendingRequests[requestId] = nil
        if callback then
            callback(nil, "DLL call failed: " .. tostring(err))
        end
        return false
    end

    OnRequestQueued()
    return true, requestId
end

-- ============================================================================
-- BACKOFF FUNCTIONS
-- ============================================================================

-- Returns: isLimited (bool), secondsRemaining (int, 0 if not limited)
function WoWTranslate_API.GetRateLimitInfo()
    local remaining = rateLimitedUntil - GetTime()
    if remaining > 0 then
        return true, math.ceil(remaining)
    end
    return false, 0
end

-- Reset backoff state; called by /wt reset so a manual recovery clears the window.
function WoWTranslate_API.ResetBackoff()
    consecutiveApiErrors = 0
    rateLimitedUntil     = 0
    rateLimitBackoff     = 15
end

-- ============================================================================
-- DEBUG FUNCTIONS
-- ============================================================================

-- Get pending request count (O(1) via maintained counter)
function WoWTranslate_API.GetPendingCount()
    return activePendingCount
end

-- Get last error thrown by a callback (nil if no error yet)
function WoWTranslate_API.GetLastCallbackError()
    return lastCallbackError
end

-- Clear all pending requests (used by /wt reset for recovery)
function WoWTranslate_API.ClearPending()
    local callbacks = {}
    for id, req in pairs(pendingRequests) do
        if req.callback then
            table.insert(callbacks, req.callback)
        end
        if req.extraCallbacks then
            for ci = 1, table.getn(req.extraCallbacks) do
                table.insert(callbacks, req.extraCallbacks[ci])
            end
        end
        pendingRequests[id] = nil
    end
    pendingTexts = {}
    activePendingCount = 0
    WoWTranslate_API.StopPolling()
    for i = 1, table.getn(callbacks) do
        pcall(callbacks[i], nil, "Cleared by reset")
    end
end

-- Get all pending request info (for debugging)
function WoWTranslate_API.GetPendingRequests()
    local info = {}
    local now = GetTime()
    for id, req in pairs(pendingRequests) do
        table.insert(info, {
            id = id,
            text = req.text,
            age = now - req.timestamp
        })
    end
    return info
end

