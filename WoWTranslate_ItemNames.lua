-- WoWTranslate_ItemNames.lua
-- Persistent itemID -> name cache (SavedVariables: WoWTranslateItemNames).
-- Why: item names normally come only from the client's WDB cache via GetItemInfo().
-- If the WDB folder is deleted before launch, every item link has to be re-requested
-- from the server and chat messages are held back while waiting. This module keeps
-- the names we have already seen, so they resolve instantly after a WDB wipe.

WoWTranslateItemNames = WoWTranslateItemNames or {}

local MAX_ENTRIES = 15000
local strbyte = string.byte
local strsub  = string.sub
local strlen  = string.len
local tinsert = table.insert
local tgetn   = table.getn
local tsort   = table.sort
local tconcat = table.concat

-- Always read the global at call time: SavedVariables are restored after this
-- file runs and replace the global table.
local function GetDB()
    local db = WoWTranslateItemNames
    if type(db) ~= "table" then
        db = {}
        WoWTranslateItemNames = db
    end
    local locale = GetLocale()
    if db.__locale ~= locale then
        -- Names are stored in the client's locale; drop them if the locale changed.
        for k in pairs(db) do db[k] = nil end
        db.__locale = locale
        db.__n = 0
    end
    return db
end

-- Static English names (WoWTranslate_ItemData.lua) are only valid on an English client.
local function IsEnglishClient()
    return string.sub(GetLocale(), 1, 2) == "en"
end

-- Returns: name (or nil), fromClient (true when GetItemInfo answered)
-- Order: the client (GetItemInfo) -> names stored from earlier sessions -> static English table.
function WoWTranslate_GetItemName(itemId)
    if not itemId then return nil, false end
    local db = GetDB()
    local name = GetItemInfo(itemId)
    if name then
        if db[itemId] == nil then
            if (db.__n or 0) < MAX_ENTRIES then
                db[itemId] = name
                db.__n = (db.__n or 0) + 1
            end
        elseif db[itemId] ~= name then
            db[itemId] = name
        end
        return name, true
    end
    if db[itemId] then
        if WoWTranslate_Trace then WoWTranslate_Trace("Item name from store (not in WDB):", itemId, db[itemId]) end
        return db[itemId], false
    end
    local static = WoWTranslate_ItemEN
    if static and static[itemId] and IsEnglishClient() then
        if WoWTranslate_Trace then WoWTranslate_Trace("Item name from static table:", itemId, static[itemId]) end
        return static[itemId], false
    end
    return nil, false
end

function WoWTranslate_ItemNamesClear()
    local db = WoWTranslateItemNames
    if type(db) == "table" then
        local locale = db.__locale or GetLocale()
        for k in pairs(db) do db[k] = nil end
        db.__locale = locale
        db.__n = 0
    else
        WoWTranslateItemNames = { __locale = GetLocale(), __n = 0 }
    end
end

-- ---------------------------------------------------------------------------
-- Plain-text Chinese item names -> English (names typed in chat without a link)
-- ---------------------------------------------------------------------------
-- Only names of at least MIN_NAME_BYTES bytes (4 Chinese characters) are used: 2 and 3
-- character names are ordinary words too often (命运 = fate, 背叛者 = traitor).
local MIN_NAME_BYTES = 12
local index = nil     -- integer first-codepoint (b1*65536 + b2*256 + b3) -> sorted entry list
local indexSource = nil

local function CompareItemBucketEntry(a, b)
    if a.nlen ~= b.nlen then return a.nlen > b.nlen end
    return a.name < b.name
end

local function BuildIndex()
    index = {}
    indexSource = WoWTranslate_ItemZH
    for name, engName in pairs(indexSource) do
        local nlen = strlen(name)
        if nlen >= MIN_NAME_BYTES then
            local b1 = strbyte(name, 1)
            if b1 and b1 >= 228 and b1 <= 233 then
                local b2 = strbyte(name, 2) or 0
                local b3 = strbyte(name, 3) or 0
                local bKey = (b1 * 65536) + (b2 * 256) + b3
                local bucket = index[bKey]
                if not bucket then bucket = {}; index[bKey] = bucket end
                tinsert(bucket, {
                    name     = name,
                    nlen     = nlen,
                    b4       = strbyte(name, 4),
                    lastByte = strbyte(name, nlen),
                    rep      = engName,
                })
            end
        end
    end
    for _, bucket in pairs(index) do
        tsort(bucket, CompareItemBucketEntry)
        local bn = tgetn(bucket)
        bucket.n = bn
        bucket.minLen = bucket[bn].nlen
    end
end

local function IsAsciiAlnum(b)
    return b and ((b >= 48 and b <= 57) or (b >= 65 and b <= 90) or (b >= 97 and b <= 122))
end

-- Finds known Chinese item names in text. Returns a list of
-- { startPos, endPos, replacement, startsWide, endsWide } (non-overlapping, left to right),
-- or nil when there is none. Only used when translating into English (unless ignoreTargetLang).
-- Names that are also glossary keys are skipped for EN: the curated glossary entry wins.
function WoWTranslate_FindItemNames(text, ignoreTargetLang)
    if not text or not WoWTranslate_ItemZH then return nil end
    if not ignoreTargetLang and WoWTranslateDB and WoWTranslateDB.incomingToLang and WoWTranslateDB.incomingToLang ~= "en" then return nil end
    if index == nil or indexSource ~= WoWTranslate_ItemZH then BuildIndex() end

    local len = strlen(text)
    if len < MIN_NAME_BYTES then return nil end
    local maxStart = len - MIN_NAME_BYTES + 1
    local glossary = WoWTranslateGlossary
    local found = nil
    local pos = 1
    while pos <= maxStart do
        local b1 = strbyte(text, pos)
        if b1 >= 228 and b1 <= 233 then      -- lead byte of a CJK ideograph
            local b2 = strbyte(text, pos + 1) or 0
            local b3 = strbyte(text, pos + 2) or 0
            local bucket = index[(b1 * 65536) + (b2 * 256) + b3]
            local matched = false
            if bucket and (len - pos + 1) >= bucket.minLen then
                local b4 = strbyte(text, pos + 3)
                for i = 1, bucket.n do
                    local e = bucket[i]
                    local endPos = pos + e.nlen - 1
                    if endPos <= len and b4 == e.b4 and strbyte(text, endPos) == e.lastByte then
                        if strsub(text, pos, endPos) == e.name and not (not ignoreTargetLang and glossary and glossary[e.name]) then
                            if not found then found = {} end
                            tinsert(found, {
                                startPos = pos, endPos = endPos,
                                replacement = e.rep,
                                startsWide = true, endsWide = true
                            })
                            pos = endPos + 1
                            matched = true
                            break
                        end
                    end
                end
            end
            if not matched then pos = pos + 3 end
        else
            pos = pos + 1
        end
    end
    return found
end

-- Convenience wrapper: the text with item names replaced, or nil when nothing was replaced.
function WoWTranslate_ReplaceItemNames(text)
    local found = WoWTranslate_FindItemNames(text)
    if not found then return nil end
    local parts, last = {}, 1
    for i = 1, tgetn(found) do
        local m = found[i]
        if m.startPos > last then tinsert(parts, strsub(text, last, m.startPos - 1)) end
        local prevByte = m.startPos > 1 and strbyte(text, m.startPos - 1) or nil
        if IsAsciiAlnum(prevByte) then tinsert(parts, " ") end
        tinsert(parts, m.replacement)
        local nextByte = strbyte(text, m.endPos + 1)
        if IsAsciiAlnum(nextByte) then tinsert(parts, " ") end
        last = m.endPos + 1
    end
    if last <= strlen(text) then tinsert(parts, strsub(text, last)) end
    return tconcat(parts, "")
end
