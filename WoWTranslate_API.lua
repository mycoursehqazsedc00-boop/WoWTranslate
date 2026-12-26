-- WoWTranslate_API.lua
-- Hub v3.4 DLL communication via UnitXP interface:
--   - C++ "error|..." synchronous return guard (zero 30s slot leaks)
--   - Single-worker DLL_INFLIGHT_MAX = 1 + 4-tier Lua Priority Queue (CRITICAL > HIGH > NORMAL > LOW)
--   - Adaptive Token-Bucket Pacer (proactive HTTP 429 prevention, 0ms CRITICAL outgoing)
--   - Multi-Request HTTP Micro-Batching (2-4 short items -> 1 HTTPS call + safe solo fallback)
--   - Per-subitem dedup fan-out, multi-callback CancelScope, and per-scope telemetry

WoWTranslate_API = {}

-- Internal state
local pendingRequests  = {}
local pendingTexts     = {}   -- dedupKey -> requestId; deduplicates identical in-flight requests
local pendingSubTarget = {}   -- dedupKey -> subEntry (batch) or req (solo) for exact dedup attachment
local dllAvailable     = false
local requestCounter   = 0
local pollFrame        = nil
local pollActive       = false
local activePendingCount = 0
local healthCheckElapsed = 0
local HEALTH_CHECK_INTERVAL = 60  -- Re-ping DLL every 60s; wakes HTTP client after alt-tab
local lastCallbackError = nil     -- last error captured from a pcall'd callback

-- Backoff state: tracks consecutive "API error" responses (e.g. HTTP 429 HTML pages).
local consecutiveApiErrors = 0
local rateLimitedUntil     = 0    -- GetTime() timestamp; 0 = not limited
local rateLimitBackoff     = 15   -- current backoff seconds (doubles on each hit, cap 300)
local BACKOFF_TRIGGER      = 3    -- consecutive API errors before backing off

-- Constants
local POLL_INTERVAL        = 0.1  -- Poll every 100ms
local REQUEST_TIMEOUT      = 30   -- Timeout requests after 30 seconds
local MAX_PENDING          = 4    -- Max results drained per poll tick
local DLL_INFLIGHT_MAX     = 1    -- C++ DLL uses 1 sequential WinHTTP worker thread
local LUA_QUEUE_MAX        = 16   -- Waiting priority queue in Lua
local CRITICAL_EXTRA_SLOTS = 4    -- Emergency headroom so CRITICAL outgoing never drops

-- Adaptive Token-Bucket Pacer (prevents background LOW floods from triggering HTTP 429)
local TOKEN_BUCKET_MAX     = 6.0  -- Instant burst capacity
local TOKEN_REFILL_PER_SEC = 1.6  -- ~96 HTTP req/min sustained (~300+ phrases/min with batching)
local LOW_RESERVE_TOKENS   = 2.5  -- Reserve >= 2.5 instant tokens for CRITICAL/HIGH/NORMAL chat
local pacerTokens          = 6.0
local pacerLastTime        = 0

-- Micro-Batching constants
local BATCH_MAX_ITEMS      = 4
local BATCH_MAX_BYTES      = 420
local BATCH_MAX_ITEM_BYTES = 180

-- Telemetry counters
local statsHttpCalls        = 0
local statsLogicalItems     = 0
local statsHttpSavedByBatch = 0
local statsDedupHits        = 0
local statsByScope          = {}

local function BumpScopeStat(scopeId)
    local k = scopeId or "Other"
    statsByScope[k] = (statsByScope[k] or 0) + 1
end

local function RefillPacerTokens()
    local now = GetTime and GetTime() or 0
    if pacerLastTime <= 0 or now < pacerLastTime then
        pacerLastTime = now
        return
    end
    local dt = now - pacerLastTime
    pacerLastTime = now
    if dt > 0 then
        pacerTokens = math.min(TOKEN_BUCKET_MAX, pacerTokens + dt * TOKEN_REFILL_PER_SEC)
    end
end

-- ============================================================================
-- DLL STATUS FUNCTIONS
-- ============================================================================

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

function WoWTranslate_API.IsAvailable()
    return dllAvailable
end

-- ============================================================================
-- DEMAND-BASED POLLING HELPERS
-- ============================================================================

local function OnRequestQueued()
    activePendingCount = activePendingCount + 1
    if not pollActive then
        WoWTranslate_API.StartPolling()
    end
end

local luaQueue        = {}   -- Waiting priority queue before DLL dispatch
local luaQueueByDedup = {}   -- dedupKey -> entry in luaQueue (O(1) dedup & priority promotion)
local luaQueueSeq     = 0

local function OnRequestCompleted()
    activePendingCount = activePendingCount - 1
    if activePendingCount < 0 then
        activePendingCount = 0
    end
    if activePendingCount == 0 and table.getn(luaQueue) == 0 then
        WoWTranslate_API.StopPolling()
    end
end

-- ============================================================================
-- TRANSLATION & MICRO-BATCHING HELPERS
-- ============================================================================

local PRIORITY_RANK = { LOW = 1, NORMAL = 2, HIGH = 3, CRITICAL = 4 }

local function CheckDllAsyncCall(success, res)
    if not success then
        return false, "DLL call failed: " .. tostring(res)
    end
    if type(res) == "string" and string.sub(res, 1, 6) == "error|" then
        return false, "DLL error: " .. string.sub(res, 7)
    end
    return true, nil
end

local function InvokeTargetCallbacks(target, translation, err)
    if not target then return end
    if target.callback then
        local ok, cbErr
        if err then
            ok, cbErr = pcall(target.callback, nil, err)
        else
            ok, cbErr = pcall(target.callback, translation, nil)
        end
        if not ok then lastCallbackError = tostring(cbErr) end
    end
    if target.extraCallbacks then
        for ci = 1, table.getn(target.extraCallbacks) do
            local ec = target.extraCallbacks[ci]
            local fn = (type(ec) == "table") and ec.fn or ec
            if fn then
                local ok, cbErr
                if err then
                    ok, cbErr = pcall(fn, nil, err)
                else
                    ok, cbErr = pcall(fn, translation, nil)
                end
                if not ok then lastCallbackError = tostring(cbErr) end
            end
        end
    end
end

local function CollectTargetCallbacks(target, outList)
    if not target then return end
    if target.callback then
        table.insert(outList, target.callback)
    end
    if target.extraCallbacks then
        for ci = 1, table.getn(target.extraCallbacks) do
            local ec = target.extraCallbacks[ci]
            local fn = (type(ec) == "table") and ec.fn or ec
            if fn then table.insert(outList, fn) end
        end
    end
end

local function CountUrlPlaceholders(text)
    local count = 0
    local pos = 1
    while true do
        local s = string.find(text, "http://ph.wt/", pos, true)
        if not s then break end
        count = count + 1
        pos = s + 13
    end
    pos = 1
    while true do
        local s = string.find(text, "http://gl.wt/", pos, true)
        if not s then break end
        count = count + 1
        pos = s + 13
    end
    return count
end

local function CanBatchEntry(e)
    if not e or e.isOutgoing or e.noBatch then return false, 0 end
    if not e.text or e.text == "" or string.len(e.text) > BATCH_MAX_ITEM_BYTES then return false, 0 end
    if string.find(e.text, "\n", 1, true) or string.find(e.text, "\r", 1, true)
       or string.find(e.text, "sp.wt/", 1, true) then
        return false, 0
    end
    local phCount = CountUrlPlaceholders(e.text)
    if phCount > 1 then return false, 0 end
    return true, phCount
end

local function CleanTranslationText(s)
    if not s then return "" end
    -- Trim leading/trailing whitespace & newlines
    s = string.gsub(s, "^[%s\r\n]+", "")
    s = string.gsub(s, "[%s\r\n]+$", "")
    -- Strip spurious spaces after apostrophes in English contractions ("doesn' t" -> "doesn't")
    s = string.gsub(s, "'%s+(%a)", "'%1")
    -- Decode literal JSON Unicode escapes if leaked by MT/DLL
    if string.find(s, "\\u", 1, true) then
        s = string.gsub(s, "\\u003d", "=")
        s = string.gsub(s, "\\u003c", "<")
        s = string.gsub(s, "\\u003e", ">")
        s = string.gsub(s, "\\u0026", "&")
        s = string.gsub(s, "\\u0027", "'")
        s = string.gsub(s, "\\u200[bBcCdD]", "")
    end
    return s
end

local function FindBatchMarker(s, idx, startPos)
    local p1 = "[Hh][Tt][Tt][Pp][Ss]?%s*:%s*//%s*[Ss][Pp]%s*%.%s*[Ww][Tt]%s*/%s*" .. idx
    local p2 = "[Ss][Pp]%s*%.%s*[Ww][Tt]%s*/%s*" .. idx
    local ms, me = string.find(s, p1, startPos)
    if not ms then
        ms, me = string.find(s, p2, startPos)
    end
    while ms do
        local nextB = string.byte(s, me + 1)
        if not (nextB and nextB >= 48 and nextB <= 57) then
            return ms, me
        end
        local nextPos = me + 1
        ms, me = string.find(s, p1, nextPos)
        if not ms then
            ms, me = string.find(s, p2, nextPos)
        end
    end
    return nil, nil
end

local function SplitBatchTranslation(translation, count)
    local pieces = {}
    local prevEnd = 0
    for idx = 2, count do
        local ms, me = FindBatchMarker(translation, idx, prevEnd + 1)
        if not ms then return nil end
        local chunk = CleanTranslationText(string.sub(translation, prevEnd + 1, ms - 1))
        if chunk == "" then return nil end
        table.insert(pieces, chunk)
        prevEnd = me
    end
    local lastChunk = CleanTranslationText(string.sub(translation, prevEnd + 1))
    if lastChunk == "" then return nil end
    table.insert(pieces, lastChunk)
    if table.getn(pieces) ~= count then return nil end
    return pieces
end

local function DispatchToDLL(entry)
    requestCounter = requestCounter + 1
    local requestId = entry.isOutgoing and ("out_" .. tostring(requestCounter)) or tostring(requestCounter)
    local req = {
        callback       = entry.callback,
        scopeId        = entry.scopeId,
        extraCallbacks = entry.extraCallbacks,
        text           = entry.text,
        dedupKey       = entry.dedupKey,
        priority       = entry.priority,
        timestamp      = GetTime(),
        isOutgoing     = entry.isOutgoing and true or false,
    }
    pendingRequests[requestId] = req
    if not req.isOutgoing and req.dedupKey then
        pendingTexts[req.dedupKey] = requestId
        pendingSubTarget[req.dedupKey] = req
    end

    local success, res = pcall(UnitXP, "WoWTranslate", "translate_async", requestId, entry.text, entry.fromLang, entry.toLang)
    local callOk, callErr = CheckDllAsyncCall(success, res)
    if not callOk then
        pendingRequests[requestId] = nil
        if not req.isOutgoing and req.dedupKey then
            pendingTexts[req.dedupKey] = nil
            pendingSubTarget[req.dedupKey] = nil
        end
        InvokeTargetCallbacks(req, nil, callErr)
        return false, "dll_error"
    end
    statsHttpCalls = statsHttpCalls + 1
    statsLogicalItems = statsLogicalItems + 1
    OnRequestQueued()
    return true, requestId
end

local function DispatchBatchToDLL(items)
    local count = table.getn(items)
    if count == 1 then
        return DispatchToDLL(items[1])
    end
    local first = items[1]
    local parts = { first.text }
    for i = 2, count do
        table.insert(parts, "\nhttp://sp.wt/" .. i .. "\n" .. items[i].text)
    end
    local joinedText = table.concat(parts)

    requestCounter = requestCounter + 1
    local requestId = "b_" .. tostring(requestCounter)
    local req = {
        batchItems = items,
        text       = joinedText,
        fromLang   = first.fromLang,
        toLang     = first.toLang,
        priority   = first.priority,
        timestamp  = GetTime(),
        isOutgoing = false,
    }
    pendingRequests[requestId] = req
    for i = 1, count do
        local sub = items[i]
        if sub.dedupKey then
            pendingTexts[sub.dedupKey] = requestId
            pendingSubTarget[sub.dedupKey] = sub
        end
    end

    local success, res = pcall(UnitXP, "WoWTranslate", "translate_async", requestId, joinedText, first.fromLang, first.toLang)
    local callOk, callErr = CheckDllAsyncCall(success, res)
    if not callOk then
        pendingRequests[requestId] = nil
        for i = 1, count do
            local sub = items[i]
            if sub.dedupKey then
                pendingTexts[sub.dedupKey] = nil
                pendingSubTarget[sub.dedupKey] = nil
            end
            InvokeTargetCallbacks(sub, nil, callErr)
        end
        return false, "dll_error"
    end
    statsHttpCalls = statsHttpCalls + 1
    statsLogicalItems = statsLogicalItems + count
    OnRequestQueued()
    return true, requestId
end

local function DrainLuaQueue()
    if not dllAvailable or GetTime() < rateLimitedUntil then return end
    RefillPacerTokens()
    while activePendingCount < DLL_INFLIGHT_MAX do
        local qn = table.getn(luaQueue)
        if qn == 0 then break end
        -- Pick highest-priority (and earliest seq) waiting entry
        local bestIdx = nil
        local bestRank = -1
        local bestSeq = nil
        for i = 1, qn do
            local e = luaQueue[i]
            local r = PRIORITY_RANK[e.priority] or 2
            if not bestIdx or r > bestRank or (r == bestRank and e.seq < bestSeq) then
                bestIdx = i
                bestRank = r
                bestSeq = e.seq
            end
        end
        if not bestIdx then break end

        -- Adaptive Token-Bucket Pacer: CRITICAL always bypasses (0ms),
        -- HIGH/NORMAL require >= 1.0 token, LOW requires >= LOW_RESERVE_TOKENS (2.5)
        if bestRank == 4 then
            pacerTokens = math.max(0, pacerTokens - 1.0)
        elseif bestRank >= 2 then
            if pacerTokens < 1.0 then
                if not pollActive then WoWTranslate_API.StartPolling() end
                break
            end
            pacerTokens = pacerTokens - 1.0
        else
            if pacerTokens < LOW_RESERVE_TOKENS then
                if not pollActive then WoWTranslate_API.StartPolling() end
                break
            end
            pacerTokens = pacerTokens - 1.0
        end

        local chosen = table.remove(luaQueue, bestIdx)
        if chosen.dedupKey then
            luaQueueByDedup[chosen.dedupKey] = nil
        end

        if chosen.callback or (chosen.extraCallbacks and table.getn(chosen.extraCallbacks) > 0) then
            local canBatch, chosenPh = CanBatchEntry(chosen)
            if canBatch then
                local batchItems = { chosen }
                local totalBytes = string.len(chosen.text)
                local totalPh    = chosenPh
                while table.getn(batchItems) < BATCH_MAX_ITEMS and table.getn(luaQueue) > 0 do
                    local peerIdx = nil
                    local peerRank = -1
                    local peerSeq = nil
                    local peerPh = 0
                    local sepLen = 16 -- "\nhttp://sp.wt/X\n"
                    for j = 1, table.getn(luaQueue) do
                        local cand = luaQueue[j]
                        if cand.fromLang == chosen.fromLang and cand.toLang == chosen.toLang then
                            local okB, cPh = CanBatchEntry(cand)
                            if okB and (totalPh + cPh) <= 2 and (totalBytes + sepLen + string.len(cand.text)) <= BATCH_MAX_BYTES then
                                local cr = PRIORITY_RANK[cand.priority] or 2
                                if not peerIdx or cr > peerRank or (cr == peerRank and cand.seq < peerSeq) then
                                    peerIdx = j
                                    peerRank = cr
                                    peerSeq = cand.seq
                                    peerPh = cPh
                                end
                            end
                        end
                    end
                    if not peerIdx then break end
                    local peer = table.remove(luaQueue, peerIdx)
                    if peer.dedupKey then
                        luaQueueByDedup[peer.dedupKey] = nil
                    end
                    if peer.callback or (peer.extraCallbacks and table.getn(peer.extraCallbacks) > 0) then
                        table.insert(batchItems, peer)
                        totalBytes = totalBytes + sepLen + string.len(peer.text)
                        totalPh = totalPh + peerPh
                    end
                end
                if table.getn(batchItems) >= 2 then
                    DispatchBatchToDLL(batchItems)
                else
                    DispatchToDLL(chosen)
                end
            else
                DispatchToDLL(chosen)
            end
        end
    end
end

-- Cancel all pending pre-DLL luaQueue callbacks registered under a given scopeId
-- (e.g. when a spoke closes its UI). Promotes remaining subscribers from other scopes,
-- removes empty entries before they hit the DLL, stops polling if idle, and invokes
-- cancelled callbacks with (nil, "cancelled") so spokes can cleanly release inFlight counters.
function WoWTranslate_API.CancelScope(scopeId)
    if not scopeId then return end
    local cancelledCbs = {}
    for i = table.getn(luaQueue), 1, -1 do
        local e = luaQueue[i]
        if e.extraCallbacks then
            for ci = table.getn(e.extraCallbacks), 1, -1 do
                local ec = e.extraCallbacks[ci]
                if type(ec) == "table" and ec.scopeId == scopeId then
                    if ec.fn then table.insert(cancelledCbs, ec.fn) end
                    table.remove(e.extraCallbacks, ci)
                end
            end
            if table.getn(e.extraCallbacks) == 0 then
                e.extraCallbacks = nil
            end
        end
        if e.scopeId == scopeId then
            if e.callback then table.insert(cancelledCbs, e.callback) end
            e.callback = nil
            e.scopeId = nil
        end
        if not e.callback and e.extraCallbacks and table.getn(e.extraCallbacks) > 0 then
            local promoted = table.remove(e.extraCallbacks, 1)
            if type(promoted) == "table" then
                e.callback = promoted.fn
                e.scopeId = promoted.scopeId
            else
                e.callback = promoted
                e.scopeId = nil
            end
            if table.getn(e.extraCallbacks) == 0 then
                e.extraCallbacks = nil
            end
        end
        if not e.callback and (not e.extraCallbacks or table.getn(e.extraCallbacks) == 0) then
            if e.dedupKey then
                luaQueueByDedup[e.dedupKey] = nil
            end
            table.remove(luaQueue, i)
        end
    end
    if activePendingCount == 0 and table.getn(luaQueue) == 0 then
        WoWTranslate_API.StopPolling()
    end
    for i = 1, table.getn(cancelledCbs) do
        local _cbOk, _cbErr = pcall(cancelledCbs[i], nil, "cancelled")
        if not _cbOk then
            lastCallbackError = tostring(_cbErr)
        end
    end
end

local function AttachCallbackToReq(req, cb, scopeId)
    if not cb or req.callback == cb then return end
    if not req.extraCallbacks then
        req.extraCallbacks = { { fn = cb, scopeId = scopeId } }
    else
        for i = 1, table.getn(req.extraCallbacks) do
            local ec = req.extraCallbacks[i]
            local fn = (type(ec) == "table") and ec.fn or ec
            if fn == cb then return end
        end
        table.insert(req.extraCallbacks, { fn = cb, scopeId = scopeId })
    end
end

-- Request an async translation
-- callback(translation, error) will be called when complete
-- priority (optional): "CRITICAL" | "HIGH" | "NORMAL" (default) | "LOW"
-- scopeId (optional): spoke tag for bulk pre-DLL cancellation & telemetry
-- toLang (optional): explicit target language override (defaults to WoWTranslateDB.incomingToLang or "en")
function WoWTranslate_API.Translate(text, callback, fromLang, priority, scopeId, toLang)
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
    toLang = toLang or (WoWTranslateDB and WoWTranslateDB.incomingToLang) or "en"
    local dedupKey = fromLang .. "\2" .. toLang .. "\2" .. text

    -- 1. Dedup against already in-flight DLL requests (supports both solo & batch sub-items)
    local existingId = pendingTexts[dedupKey]
    if existingId then
        local existingReq = pendingRequests[existingId]
        local targetObj = pendingSubTarget[dedupKey] or existingReq
        if targetObj then
            if existingReq and (PRIORITY_RANK[priority] or 2) > (PRIORITY_RANK[existingReq.priority] or 2) then
                existingReq.priority = priority
            end
            statsDedupHits = statsDedupHits + 1
            if callback then
                AttachCallbackToReq(targetObj, callback, scopeId)
                return true, "dedup_attached"
            end
        end
        return false, "dedup"
    end

    -- 2. Dedup against waiting Lua priority queue (REAL Priority Promotion!)
    local queuedEntry = luaQueueByDedup[dedupKey]
    if queuedEntry then
        if (PRIORITY_RANK[priority] or 2) > (PRIORITY_RANK[queuedEntry.priority] or 2) then
            queuedEntry.priority = priority
        end
        statsDedupHits = statsDedupHits + 1
        if callback then
            AttachCallbackToReq(queuedEntry, callback, scopeId)
            return true, "dedup_attached"
        end
        return false, "dedup"
    end

    -- Silently skip during API error backoff window.
    if GetTime() < rateLimitedUntil then
        return false, "rate_limited"
    end

    -- Drain any ready queued items first (recovers immediately when rate-limit window expires)
    DrainLuaQueue()

    -- Enqueue in Lua priority queue (LOW reserves 2 slots for HIGH/NORMAL live chat)
    local qLen = table.getn(luaQueue)
    local maxForPriority
    if priority == "CRITICAL" then
        maxForPriority = LUA_QUEUE_MAX + CRITICAL_EXTRA_SLOTS
    elseif priority == "LOW" and LUA_QUEUE_MAX > 2 then
        maxForPriority = LUA_QUEUE_MAX - 2
    else
        maxForPriority = LUA_QUEUE_MAX
    end
    if qLen >= maxForPriority then
        return false, (priority == "LOW" and qLen < LUA_QUEUE_MAX) and "queue_reserved" or "queue_full"
    end

    luaQueueSeq = luaQueueSeq + 1
    local entry = {
        callback       = callback,
        extraCallbacks = nil,
        text           = text,
        fromLang       = fromLang,
        toLang         = toLang,
        dedupKey       = dedupKey,
        priority       = priority,
        seq            = luaQueueSeq,
        scopeId        = scopeId,
        isOutgoing     = false,
        noBatch        = false,
        timestamp      = GetTime(),
    }

    BumpScopeStat(scopeId)
    table.insert(luaQueue, entry)
    luaQueueByDedup[dedupKey] = entry
    if not pollActive then
        WoWTranslate_API.StartPolling()
    end
    DrainLuaQueue()
    return true, "queued"
end

-- ============================================================================
-- POLLING SYSTEM
-- ============================================================================

-- Split a DLL result "requestId|translation|error".
-- The translation may itself contain "|" (for example "WTS | 100g"), so the error
-- is whatever follows the LAST pipe.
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

local function HandleApiErrorBackoff(err)
    if err == "rate limited" then
        rateLimitedUntil     = GetTime() + rateLimitBackoff
        rateLimitBackoff     = math.min(rateLimitBackoff * 2, 300)
        consecutiveApiErrors = 0
    elseif err == "API error" then
        consecutiveApiErrors = consecutiveApiErrors + 1
        if consecutiveApiErrors >= BACKOFF_TRIGGER then
            rateLimitedUntil     = GetTime() + rateLimitBackoff
            rateLimitBackoff     = math.min(rateLimitBackoff * 2, 300)
            consecutiveApiErrors = 0
        end
    else
        consecutiveApiErrors = 0
    end
end

-- Poll DLL for completed translations (drain up to MAX_PENDING results per tick)
local function PollTranslations()
    -- Pump waiting Lua priority queue first (refills pacer tokens & resumes after backoff)
    DrainLuaQueue()
    if dllAvailable then
        for _ = 1, MAX_PENDING do
            local success, result = pcall(UnitXP, "WoWTranslate", "poll")

            if not success then
                dllAvailable = false
                break
            end

            if not result or result == "" then
                break
            end

            local requestId, translation, err = ParseResult(result)
            if requestId and pendingRequests[requestId] then
                local req = pendingRequests[requestId]
                pendingRequests[requestId] = nil
                local hasErr = (err and err ~= "")

                if req.batchItems then
                    local items = req.batchItems
                    local count = table.getn(items)
                    for i = 1, count do
                        local sub = items[i]
                        if sub.dedupKey then
                            pendingTexts[sub.dedupKey] = nil
                            pendingSubTarget[sub.dedupKey] = nil
                        end
                    end
                    OnRequestCompleted()

                    if hasErr then
                        HandleApiErrorBackoff(err)
                        for i = 1, count do
                            InvokeTargetCallbacks(items[i], nil, err)
                        end
                    else
                        consecutiveApiErrors = 0
                        rateLimitBackoff     = 15
                        local pieces = SplitBatchTranslation(translation, count)
                        if pieces then
                            statsHttpSavedByBatch = statsHttpSavedByBatch + (count - 1)
                            for i = 1, count do
                                InvokeTargetCallbacks(items[i], pieces[i], nil)
                            end
                        else
                            -- Safe Solo Fallback: Google dropped/corrupted a separator -> re-queue individually
                            local now = GetTime()
                            for i = 1, count do
                                local sub = items[i]
                                sub.noBatch = true
                                sub.timestamp = now
                                table.insert(luaQueue, sub)
                                if sub.dedupKey then
                                    luaQueueByDedup[sub.dedupKey] = sub
                                end
                            end
                            if not pollActive then
                                WoWTranslate_API.StartPolling()
                            end
                        end
                    end
                    DrainLuaQueue()
                else
                    if not req.isOutgoing and req.dedupKey then
                        pendingTexts[req.dedupKey] = nil
                        pendingSubTarget[req.dedupKey] = nil
                    end
                    OnRequestCompleted()
                    DrainLuaQueue()

                    if hasErr then
                        HandleApiErrorBackoff(err)
                        InvokeTargetCallbacks(req, nil, err)
                    else
                        consecutiveApiErrors = 0
                        rateLimitBackoff     = 15
                        translation = CleanTranslationText(translation)
                        InvokeTargetCallbacks(req, translation, nil)
                    end
                end
            end
        end
    end

    -- Cleanup timed-out requests (collect callbacks before invoking so callbacks never mutate tables during pairs())
    local now = GetTime()
    local timedOutCallbacks = nil
    for id, req in pairs(pendingRequests) do
        if now - req.timestamp > REQUEST_TIMEOUT then
            pendingRequests[id] = nil
            if req.batchItems then
                for i = 1, table.getn(req.batchItems) do
                    local sub = req.batchItems[i]
                    if sub.dedupKey then
                        pendingTexts[sub.dedupKey] = nil
                        pendingSubTarget[sub.dedupKey] = nil
                    end
                    if not timedOutCallbacks then timedOutCallbacks = {} end
                    CollectTargetCallbacks(sub, timedOutCallbacks)
                end
            else
                if not req.isOutgoing and req.dedupKey then
                    pendingTexts[req.dedupKey] = nil
                    pendingSubTarget[req.dedupKey] = nil
                end
                if not timedOutCallbacks then timedOutCallbacks = {} end
                CollectTargetCallbacks(req, timedOutCallbacks)
            end
            OnRequestCompleted()
        end
    end
    -- Also expire timed-out items still waiting in luaQueue (reverse iteration for safe removal)
    for i = table.getn(luaQueue), 1, -1 do
        local e = luaQueue[i]
        if (now - (e.timestamp or now)) > REQUEST_TIMEOUT then
            if e.dedupKey then
                luaQueueByDedup[e.dedupKey] = nil
            end
            table.remove(luaQueue, i)
            if not timedOutCallbacks then timedOutCallbacks = {} end
            CollectTargetCallbacks(e, timedOutCallbacks)
        end
    end
    if activePendingCount == 0 and table.getn(luaQueue) == 0 then
        WoWTranslate_API.StopPolling()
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

function WoWTranslate_API.StopPolling()
    if pollFrame and pollActive then
        pollFrame:SetScript("OnUpdate", nil)
    end
    pollActive = false
end

-- Passive health check: re-ping DLL every 60s so we detect silent failure and
-- keep the DLL's HTTP connection warm (prevents alt-tab stall).
if type(C_Timer) == "table" and type(C_Timer.NewTicker) == "function" then
    C_Timer.NewTicker(HEALTH_CHECK_INTERVAL, function()
        WoWTranslate_API.CheckDLL()
    end)
else
    local healthCheckFrame = CreateFrame("Frame")
    healthCheckFrame:SetScript("OnUpdate", function()
        healthCheckElapsed = healthCheckElapsed + arg1
        if healthCheckElapsed >= HEALTH_CHECK_INTERVAL then
            healthCheckElapsed = 0
            WoWTranslate_API.CheckDLL()
        end
    end)
end

-- ============================================================================
-- OUTGOING TRANSLATION (CRITICAL priority lane, never dropped by background floods)
-- ============================================================================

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

    if GetTime() < rateLimitedUntil then
        if callback then callback(nil, "Rate limited, try again shortly") end
        return false
    end

    DrainLuaQueue()

    if table.getn(luaQueue) >= (LUA_QUEUE_MAX + CRITICAL_EXTRA_SLOTS) then
        if callback then callback(nil, "Queue full, try again shortly") end
        return false
    end

    local fromLang = WoWTranslateDB and WoWTranslateDB.outgoingFromLang or "en"
    local toLang   = WoWTranslateDB and WoWTranslateDB.outgoingToLang or "zh"

    luaQueueSeq = luaQueueSeq + 1
    local entry = {
        callback       = callback,
        extraCallbacks = nil,
        text           = text,
        fromLang       = fromLang,
        toLang         = toLang,
        dedupKey       = nil,
        priority       = "CRITICAL",
        seq            = luaQueueSeq,
        scopeId        = "Outgoing",
        isOutgoing     = true,
        noBatch        = true,
        timestamp      = GetTime(),
    }

    BumpScopeStat("Outgoing")
    table.insert(luaQueue, entry)
    if not pollActive then
        WoWTranslate_API.StartPolling()
    end
    DrainLuaQueue()
    return true
end

-- ============================================================================
-- BACKOFF & TELEMETRY FUNCTIONS
-- ============================================================================

function WoWTranslate_API.GetRateLimitInfo()
    local remaining = rateLimitedUntil - GetTime()
    if remaining > 0 then
        return true, math.ceil(remaining)
    end
    return false, 0
end

function WoWTranslate_API.ResetBackoff()
    consecutiveApiErrors = 0
    rateLimitedUntil     = 0
    rateLimitBackoff     = 15
    pacerTokens          = TOKEN_BUCKET_MAX
    pacerLastTime        = GetTime and GetTime() or 0
end

function WoWTranslate_API.GetStats()
    RefillPacerTokens()
    return {
        httpCalls        = statsHttpCalls,
        logicalItems     = statsLogicalItems,
        httpSavedByBatch = statsHttpSavedByBatch,
        dedupHits        = statsDedupHits,
        byScope          = statsByScope,
        tokens           = pacerTokens,
        maxTokens        = TOKEN_BUCKET_MAX,
        inFlight         = activePendingCount,
        queued           = table.getn(luaQueue),
    }
end

-- ============================================================================
-- DEBUG FUNCTIONS
-- ============================================================================

function WoWTranslate_API.GetPendingCount()
    return activePendingCount + table.getn(luaQueue)
end

function WoWTranslate_API.GetLastCallbackError()
    return lastCallbackError
end

function WoWTranslate_API.ClearPending()
    local callbacks = {}
    for id, req in pairs(pendingRequests) do
        if req.batchItems then
            for i = 1, table.getn(req.batchItems) do
                CollectTargetCallbacks(req.batchItems[i], callbacks)
            end
        else
            CollectTargetCallbacks(req, callbacks)
        end
        pendingRequests[id] = nil
    end
    for i = 1, table.getn(luaQueue) do
        CollectTargetCallbacks(luaQueue[i], callbacks)
    end
    luaQueue = {}
    luaQueueByDedup = {}
    pendingTexts = {}
    pendingSubTarget = {}
    activePendingCount = 0
    WoWTranslate_API.StopPolling()
    for i = 1, table.getn(callbacks) do
        pcall(callbacks[i], nil, "Cleared by reset")
    end
end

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
