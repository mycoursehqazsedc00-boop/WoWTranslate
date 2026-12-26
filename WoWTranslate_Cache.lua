-- WoWTranslate_Cache.lua
-- Translation cache (SavedVariables) with usage ranking and a user dictionary.
--
-- Lookup order for every cache read: user dictionary -> cache -> shared (community) dictionary.
--   WoWTranslateDict[text]  = translation   curated by the user (/wt dict), never pruned
--   WoWTranslateCache[text] = { translation, hits, lastDay }   (legacy: plain string)
--
-- Pruning runs once per login (never mid-session, so no hitching):
--   * entries seen only once and unused for STALE_DAYS are deleted
--   * if the cache is still above MAX_ENTRIES it is cut down to PRUNE_TO, lowest
--     "chance of coming back" first (hits, decayed by age)
--   * entries seen at least KEEP_HITS times are protected (they act as the learned dictionary)

WoWTranslateCache = WoWTranslateCache or {}
WoWTranslateDict  = WoWTranslateDict  or {}

local MAX_ENTRIES = 4000
local PRUNE_TO    = 3000
local KEEP_HITS   = 5
local KEEP_DAYS   = 90
local STALE_DAYS  = 45

-- Hub v3.2 Two-Tier Cache (flattened parallel tables: 0 sub-tables = ~175 KB RAM saved):
--   Tier 1 (Session RAM): fixed O(1) 2,000-slot ring for first-seen & pure-glossary entries.
--   Tier 2 (SavedVariables Disk): promoted only when a non-glossary entry is hit again after > 2.0s
--   (prevents same-frame multi-addon bursts from polluting SavedVariables).
--   Exceptions written directly to Disk: WoWTranslateDict (/wt fix) and "\1" player/guild name keys.
local SESSION_MAX        = 2000
local PROMOTE_MIN_AGE_S  = 2.0
local sessionTrans       = {}   -- key -> translation string
local sessionTs          = {}   -- key -> GetTime() timestamp
local sessionGlossary    = {}   -- key -> true (when pure-glossary) or nil
local sessionRing        = {}   -- 1..SESSION_MAX fixed ring of keys (O(1) pointer, no table.remove)
local sessionHead        = 0
local sessionCount       = 0

local cacheHits = 0
local cacheMisses = 0
local lastPruned = 0
local lastHitKey = nil
local lastHitTime = 0

local function PutSessionCache(key, translation, glossaryOnly)
    if sessionTrans[key] ~= nil then
        sessionTrans[key] = translation
        sessionTs[key] = GetTime and GetTime() or 0
        if not glossaryOnly then sessionGlossary[key] = nil end
        return
    end
    sessionHead = (sessionHead == SESSION_MAX) and 1 or (sessionHead + 1)
    local oldKey = sessionRing[sessionHead]
    if oldKey and oldKey ~= key and sessionTrans[oldKey] ~= nil then
        sessionTrans[oldKey] = nil
        sessionTs[oldKey] = nil
        sessionGlossary[oldKey] = nil
        sessionCount = sessionCount - 1
    end
    sessionRing[sessionHead] = key
    sessionTrans[key] = translation
    sessionTs[key] = GetTime and GetTime() or 0
    sessionGlossary[key] = glossaryOnly and true or nil
    sessionCount = sessionCount + 1
end

local function Today()
    if time then return math.floor(time() / 86400) end
    return 0   -- no clock available: age-based pruning is skipped, size-based pruning still works
end

-- Last translated lines (newest first), so a bad translation can be fixed with
-- /wt fix without typing the original text (the 1.12 chat box cannot input CJK).
local recent = {}
local RECENT_MAX = 8

-- Debug trace (/wt debug). The sink is wired up by WoWTranslate.lua; no-op until then.
local function Trace(a, b, c, d)
    if WoWTranslate_Trace then WoWTranslate_Trace(a, b, c, d) end
end

local function Remember(cacheKey, translation, tier, displayRaw)
    -- Player/guild name keys start with byte 1; they are not chat lines.
    if string.byte(cacheKey, 1) == 1 then return end
    for i = 1, table.getn(recent) do
        if recent[i][1] == cacheKey then
            recent[i][2] = translation   -- same line seen by another chat frame
            if displayRaw then recent[i][3] = displayRaw end
            return
        end
    end
    table.insert(recent, 1, { cacheKey, translation, displayRaw or cacheKey })
    if table.getn(recent) > RECENT_MAX then table.remove(recent) end
    Trace("Lookup hit:", tier or "save", string.sub(displayRaw or cacheKey, 1, 40))
end

-- Check if a translation exists (dictionary first, then cache)
function WoWTranslate_CacheGet(text)
    local dict = WoWTranslateDict
    if type(dict) == "table" and dict[text] then
        cacheHits = cacheHits + 1
        Remember(text, dict[text], "dictionary")
        return dict[text], true
    end

    local e = WoWTranslateCache[text]
    if e then
        cacheHits = cacheHits + 1
        if type(e) == "table" then
            -- The same chat line fires once per chat frame; count it once.
            local now = GetTime()
            if lastHitKey ~= text or (now - lastHitTime) > 2 then
                e[2] = (e[2] or 1) + 1
                e[3] = Today()
            end
            lastHitKey = text
            lastHitTime = now
            Remember(text, e[1], "cache")
            return e[1], true
        end
        Remember(text, e, "cache(legacy)")
        return e, true   -- legacy plain string; upgraded at next login prune
    end

    -- Tier 1: Session RAM cache (promote to SavedVariables disk only if seen again after > 2.0s)
    local sTrans = sessionTrans[text]
    if sTrans ~= nil then
        cacheHits = cacheHits + 1
        local now = GetTime and GetTime() or 0
        if not sessionGlossary[text] and (now - (sessionTs[text] or 0)) > PROMOTE_MIN_AGE_S then
            WoWTranslateCache[text] = { sTrans, 2, Today() }
            sessionTrans[text] = nil
            sessionTs[text] = nil
            sessionGlossary[text] = nil
            sessionCount = sessionCount - 1
        end
        Remember(text, sTrans, "session")
        return sTrans, true
    end

    -- Community dictionary (64 Packed String Buckets + legacy hash table; read-only, 0 alloc on miss)
    local sharedVal = WoWTranslate_SharedGet and WoWTranslate_SharedGet(text)
        or (type(WoWTranslate_SharedDict) == "table" and WoWTranslate_SharedDict[text])
    if sharedVal then
        cacheHits = cacheHits + 1
        Remember(text, sharedVal, "shared")
        return sharedVal, true
    end

    cacheMisses = cacheMisses + 1
    return nil, false
end

-- ---------------------------------------------------------------------------
-- Hub-and-Spoke Event Bus (ON_TRANSLATED)
-- Allows companion addons (DifficultBulletinBoard, Meeting, etc.) to receive
-- translations pushed by WoWTranslate without issuing duplicate DLL requests.
-- ---------------------------------------------------------------------------
local translationCallbacks = {}
local firingTranslationCallbacks = false

function WoWTranslate_RegisterCallback(eventName, fn)
    if eventName ~= "ON_TRANSLATED" or type(fn) ~= "function" then return false end
    for i = 1, table.getn(translationCallbacks) do
        if translationCallbacks[i] == fn then return true end
    end
    table.insert(translationCallbacks, fn)
    return true
end

function WoWTranslate_UnregisterCallback(eventName, fn)
    if eventName ~= "ON_TRANSLATED" or type(fn) ~= "function" then return false end
    for i = table.getn(translationCallbacks), 1, -1 do
        if translationCallbacks[i] == fn then
            table.remove(translationCallbacks, i)
            return true
        end
    end
    return false
end

local function FireOnTranslated(key, translation, cacheKey)
    if firingTranslationCallbacks then return end
    local count = table.getn(translationCallbacks)
    if count == 0 then return end
    -- Skip internal player/guild name cache keys ("\1wt_name:...", "\1wt_guild:...")
    if string.byte(key, 1) == 1 then return end
    -- Unpack target-language prefix "<lang>\2<rawText>" (default "en" when unprefixed)
    local rawText = key
    local targetLang = "en"
    local sepPos = string.find(key, "\2", 1, true)
    if sepPos and sepPos > 1 and sepPos <= 6 then
        targetLang = string.sub(key, 1, sepPos - 1)
        rawText = string.sub(key, sepPos + 1)
    end
    -- Hub v3.4: unpack normalized templateKey (without "<lang>\2" prefix) as 5th arg
    -- so spokes (e.g. DBB2) can fan out 1 translation across sibling rows with different item links.
    local templateKey = nil
    if cacheKey and cacheKey ~= "" and string.byte(cacheKey, 1) ~= 1 then
        local cSep = string.find(cacheKey, "\2", 1, true)
        if cSep and cSep > 1 and cSep <= 6 then
            templateKey = string.sub(cacheKey, cSep + 1)
        else
            templateKey = cacheKey
        end
    end
    -- Hub v3.1: pre-reconstruct hyperlinks ONCE so all subscribed addons receive the
    -- ready-to-display string as the 4th arg without redundant SplitIntoSegments work.
    local reconstructed = translation
    if WoWTranslate_ReconstructMessage and string.find(rawText, "|H", 1, true) then
        reconstructed = WoWTranslate_ReconstructMessage(rawText, translation)
    end
    firingTranslationCallbacks = true
    -- Snapshot callback list so unregistering inside a callback never skips or calls nil
    local snap = {}
    for i = 1, count do
        snap[i] = translationCallbacks[i]
    end
    for i = 1, count do
        if snap[i] then
            pcall(snap[i], rawText, translation, targetLang, reconstructed, templateKey)
        end
    end
    firingTranslationCallbacks = false
end

-- Save a translation to cache (Two-Tier: Session RAM first, SavedVariables Disk on repeat > 2s).
-- quiet = true: do not list in recent-lines buffer and do not fire ON_TRANSLATED.
-- notifyRawText (optional): original rawText (with hyperlinks) to pass to ON_TRANSLATED listeners
--   so DBB/Meeting O(1) rawText maps still match even when cacheKey is normalized plainText.
-- glossaryOnly (optional): true for 100% glossary resolutions (kept in Session RAM only, never Disk).
function WoWTranslate_CacheSave(text, translation, quiet, notifyRawText, glossaryOnly)
    if text and translation and text ~= "" and translation ~= "" then
        if not quiet then Remember(text, translation, "save", notifyRawText) end
        local isNameKey = (string.byte(text, 1) == 1)
        local changed = true
        local e = WoWTranslateCache[text]
        if type(e) == "table" then
            changed = (e[1] ~= translation)
            e[1] = translation
        elseif e ~= nil then
            changed = (e ~= translation)
            WoWTranslateCache[text] = { translation, 1, Today() }
        elseif isNameKey then
            -- Player/guild name keys always persist directly to Disk
            WoWTranslateCache[text] = { translation, 1, Today() }
        else
            if sessionTrans[text] ~= nil then
                changed = (sessionTrans[text] ~= translation)
            end
            PutSessionCache(text, translation, glossaryOnly)
        end
        local notifyKey = text
        if notifyRawText and notifyRawText ~= "" then
            local sepPos = string.find(text, "\2", 1, true)
            if sepPos and sepPos > 1 and sepPos <= 6 then
                notifyKey = string.sub(text, 1, sepPos) .. notifyRawText
            else
                notifyKey = notifyRawText
            end
        end
        if WoWTranslate_InvalidateBurstMemo then
            WoWTranslate_InvalidateBurstMemo(text, notifyKey)
        end
        if not quiet and changed then
            FireOnTranslated(notifyKey, translation, text)
        end
        return true
    end
    return false
end

-- ---------------------------------------------------------------------------
-- User dictionary
-- ---------------------------------------------------------------------------
function WoWTranslate_DictSet(text, translation, quiet, notifyRawText)
    if not text or not translation or text == "" or translation == "" then return false end
    if type(WoWTranslateDict) ~= "table" then WoWTranslateDict = {} end
    WoWTranslateDict[text] = translation
    if WoWTranslate_InvalidateBurstMemo then WoWTranslate_InvalidateBurstMemo() end
    if not quiet then
        local notifyKey = text
        if notifyRawText and notifyRawText ~= "" then
            local sepPos = string.find(text, "\2", 1, true)
            if sepPos and sepPos > 1 and sepPos <= 6 then
                notifyKey = string.sub(text, 1, sepPos) .. notifyRawText
            else
                notifyKey = notifyRawText
            end
        end
        FireOnTranslated(notifyKey, translation, text)
    end
    return true
end

function WoWTranslate_DictDel(text)
    if type(WoWTranslateDict) == "table" and WoWTranslateDict[text] then
        WoWTranslateDict[text] = nil
        if WoWTranslate_InvalidateBurstMemo then WoWTranslate_InvalidateBurstMemo() end
        return true
    end
    return false
end

function WoWTranslate_DictCount()
    local n = 0
    if type(WoWTranslateDict) == "table" then
        for _ in pairs(WoWTranslateDict) do n = n + 1 end
    end
    return n
end

-- Recent translated lines, newest first: list of { sourceText, translation }
function WoWTranslate_RecentList()
    return recent
end

-- Replace the translation of recent line n with the user's own text (stored in the user dictionary)
function WoWTranslate_FixRecent(n, english)
    local r = recent[n]
    if not r or not english or english == "" then return false, 0 end
    local prevTranslation = r[2]
    WoWTranslate_DictSet(r[1], english, true)
    r[2] = english
    local notifyKey = r[1]
    if r[3] and r[3] ~= "" then
        local sepPos = string.find(r[1], "\2", 1, true)
        if sepPos and sepPos > 1 and sepPos <= 6 then
            notifyKey = string.sub(r[1], 1, sepPos) .. r[3]
        else
            notifyKey = r[3]
        end
    end
    FireOnTranslated(notifyKey, english, r[1])
    local chatUpdated = 0
    if WoWTranslate_RewriteFixedChatLines and prevTranslation and prevTranslation ~= english then
        chatUpdated = WoWTranslate_RewriteFixedChatLines(r[3] or r[1], prevTranslation, english) or 0
    end
    Trace("Dictionary fix saved for line", n, "chatUpdated=", chatUpdated)
    return true, chatUpdated
end

function WoWTranslate_SharedCount()
    local n = WoWTranslate_SharedBucketTotal or 0
    if type(WoWTranslate_SharedDict) == "table" then
        for _ in pairs(WoWTranslate_SharedDict) do n = n + 1 end
    end
    return n
end

-- ---------------------------------------------------------------------------
-- Pruning (login only)
-- ---------------------------------------------------------------------------
function WoWTranslate_CachePrune()
    local cache = WoWTranslateCache
    if type(cache) ~= "table" then return 0 end
    local today = Today()
    local removed = 0
    local total = 0

    -- Pass 1: upgrade legacy strings, drop stale single-use entries.
    local stale = {}
    for k, v in pairs(cache) do
        if type(v) == "string" then
            cache[k] = { v, 1, today }   -- existing key: safe during traversal
            total = total + 1
        elseif type(v) == "table" and v[1] then
            local hits = v[2] or 1
            local age = today - (v[3] or today)
            if hits <= 1 and age > STALE_DAYS then
                table.insert(stale, k)
            else
                total = total + 1
            end
        else
            table.insert(stale, k)   -- malformed
        end
    end
    for i = 1, table.getn(stale) do
        cache[stale[i]] = nil
        removed = removed + 1
    end

    -- Pass 2: still too big -> remove the least likely to come back.
    if total > MAX_ENTRIES then
        local list = {}
        for k, v in pairs(cache) do
            local hits = v[2] or 1
            local age = today - (v[3] or today)
            if not (hits >= KEEP_HITS and age <= KEEP_DAYS) then
                table.insert(list, { k, hits / (1 + age / 7) })
            end
        end
        table.sort(list, function(a, b) return a[2] < b[2] end)
        local need = total - PRUNE_TO
        for i = 1, table.getn(list) do
            if need <= 0 then break end
            cache[list[i][1]] = nil
            removed = removed + 1
            total = total - 1
            need = need - 1
        end
    end

    lastPruned = removed
    Trace("Cache prune: removed", removed, "kept", total)
    return removed
end

-- Prune once at login, after SavedVariables are loaded.
local pruneFrame = CreateFrame("Frame")
pruneFrame:RegisterEvent("PLAYER_LOGIN")
pruneFrame:SetScript("OnEvent", function()
    if type(WoWTranslateCache) ~= "table" then WoWTranslateCache = {} end
    if type(WoWTranslateDict) ~= "table" then WoWTranslateDict = {} end
    WoWTranslate_CachePrune()
    this:UnregisterEvent("PLAYER_LOGIN")
end)

-- Get cache statistics
function WoWTranslate_CacheStats()
    local count = 0
    for _ in pairs(WoWTranslateCache) do
        count = count + 1
    end
    return {
        entries = count,
        sessionEntries = sessionCount,
        hits = cacheHits,
        misses = cacheMisses,
        hitRate = (cacheHits + cacheMisses > 0) and
                  (cacheHits / (cacheHits + cacheMisses) * 100) or 0,
        pruned = lastPruned,
        dictEntries = WoWTranslate_DictCount(),
        sharedEntries = WoWTranslate_SharedCount()
    }
end

-- Clear the cache (the user dictionary is kept)
function WoWTranslate_CacheClear()
    WoWTranslateCache = {}
    sessionTrans = {}
    sessionTs = {}
    sessionGlossary = {}
    sessionRing = {}
    sessionHead = 0
    sessionCount = 0
    cacheHits = 0
    cacheMisses = 0
    if WoWTranslate_InvalidateBurstMemo then WoWTranslate_InvalidateBurstMemo() end
end

-- Reset session statistics only
function WoWTranslate_CacheResetStats()
    cacheHits = 0
    cacheMisses = 0
    if WoWTranslate_InvalidateBurstMemo then WoWTranslate_InvalidateBurstMemo() end
end
