#!/usr/bin/env node
// build_shared_dict.js — Offline builder for WoWTranslate_SharedDict.lua (64 Packed String Buckets).
// Not loaded by WoW (.toc ignores tools/).
//
// Usage:
//   node tools/build_shared_dict.js "<SavedVariables1.lua>" ["<SavedVariables2.lua>" ...] [--min-hits 2] [--max-entries 3500] [--max-bytes 120] [--out WoWTranslate_SharedDict.lua]

'use strict';
const fs = require('fs');
const path = require('path');

function parseArgs(argv) {
    const opts = {
        inputs: [],
        minHits: 2,
        maxEntries: 3500,
        maxBytes: 120,
        out: path.join(__dirname, '..', 'WoWTranslate_SharedDict.lua'),
    };
    for (let i = 2; i < argv.length; i++) {
        const a = argv[i];
        if (a === '--min-hits' && argv[i + 1]) opts.minHits = parseInt(argv[++i], 10);
        else if (a === '--max-entries' && argv[i + 1]) opts.maxEntries = parseInt(argv[++i], 10);
        else if (a === '--max-bytes' && argv[i + 1]) opts.maxBytes = parseInt(argv[++i], 10);
        else if (a === '--out' && argv[i + 1]) opts.out = argv[++i];
        else if (!a.startsWith('--')) opts.inputs.push(a);
    }
    return opts;
}

// Exact byte-for-byte mirror of NormalizeCacheText in WoWTranslate.lua
function normalizeCacheKey(rawKey) {
    let prefix = '';
    let body = rawKey;
    const sep = rawKey.indexOf('\x02');
    if (sep > 0 && sep <= 6) {
        prefix = rawKey.slice(0, sep + 1);
        body = rawKey.slice(sep + 1);
    }
    if (body.includes('|H')) {
        let ph = 0;
        body = body.replace(/(?:\|c[0-9a-fA-F]{8})?\|H[^|]+\|h\[[^\]]+\]\|h(?:\|r)?/g, () => ` http://ph.wt/${++ph} `);
        body = body.replace(/\|c[\s\S]{8}/g, '').replace(/\|r/g, '');
    }
    body = body.replace(/\+{3,}/g, '++').replace(/~{3,}/g, '~').replace(/!{3,}/g, '!!').replace(/\s+/g, ' ').trim();
    return prefix + body;
}

// Exact byte-level DJB2-mod-65521 hash matching WoWTranslate_SharedBucketIndex in Lua 5.0
function bucketIndex(key) {
    const buf = Buffer.from(key, 'utf8');
    let h = buf.length;
    for (let i = 0; i < buf.length; i++) {
        h = (h * 33 + buf[i]) % 65521;
    }
    return (h % 64) + 1;
}

function unescapeLuaString(s) {
    return s.replace(/\\(\d{1,3}|[ntr\\"'])/g, (_, esc) => {
        if (esc === 'n') return '\n';
        if (esc === 't') return '\t';
        if (esc === 'r') return '\r';
        if (esc === '\\') return '\\';
        if (esc === '"') return '"';
        if (esc === "'") return "'";
        return String.fromCharCode(parseInt(esc, 10));
    });
}

function escapeLuaString(s) {
    let out = '';
    for (let i = 0; i < s.length; i++) {
        const code = s.charCodeAt(i);
        if (s[i] === '\\') out += '\\\\';
        else if (s[i] === '"') out += '\\"';
        else if (s[i] === '\n') out += '\\n';
        else if (s[i] === '\r') out += '\\r';
        else if (code < 32) out += '\\' + String(code).padStart(3, '0');
        else out += s[i];
    }
    return out;
}

function loadGlossaryExactKeys() {
    const glPath = path.join(__dirname, '..', 'WoWTranslate_Glossary.lua');
    const set = new Set();
    if (!fs.existsSync(glPath)) return set;
    const src = fs.readFileSync(glPath, 'utf8');
    const re = /^WoWTranslateGlossary\["((?:[^"\\]|\\.)*)"\]/gm;
    let m;
    while ((m = re.exec(src)) !== null) set.add(unescapeLuaString(m[1]));
    return set;
}

function extractTopLevelBlock(src, varName) {
    const marker = `${varName} = {`;
    const start = src.indexOf(marker);
    if (start === -1) return null;
    const end = src.search(/\r?\n\}/g);
    let endPos = -1;
    const reEnd = /\r?\n\}/g;
    reEnd.lastIndex = start;
    const m = reEnd.exec(src);
    if (m) endPos = m.index;
    return src.slice(start, endPos !== -1 ? endPos : undefined);
}

function buildFromSavedVariables(opts) {
    const validInputs = (opts.inputs || []).filter((p) => p && fs.existsSync(p));
    if (validInputs.length === 0) {
        console.error('Usage: node tools/build_shared_dict.js "<SavedVariables1.lua>" ["<SavedVariables2.lua>" ...] [--min-hits 2] [--max-entries 3500] [--max-bytes 120] [--out WoWTranslate_SharedDict.lua]');
        process.exit(1);
    }

    const glossaryExact = loadGlossaryExactKeys();
    const entries = new Map(); // normKey -> { key, val, hits, day, bestSingleHits }

    const EN_SYSTEM_TEMPLATES = [
        ' has joined the raid group',
        ' has left the raid group',
        ' has joined the party',
        ' has left the party',
        ' has selected Need for:',
        ' has selected Greed for:',
        ' passed on:',
        'You have invited ',
        ' receives loot:',
        'You receive loot:',
        ' has come online',
        ' has gone offline',
        'A tragedy has occurred.',
        ' in Hardcore mode!',
        ' has transcended death and reached level ',
        ' has laughed in the face of death in the Hardcore challenge',
    ];

    function addEntry(rawKey, val, hits, day) {
        if (!rawKey || !val) return;
        if (rawKey.charCodeAt(0) === 1) return; // skip player/guild name keys
        if (/[\n\r\x01]/.test(rawKey) || /[\n\r\x01]/.test(val)) return;

        const normKey = normalizeCacheKey(rawKey);
        if (!normKey || Buffer.byteLength(normKey, 'utf8') > opts.maxBytes) return;
        if (glossaryExact.has(normKey)) return;

        // Quality filters: drop leaked internal placeholders, English system/Hardcore templates, or untranslated copies
        if (/https?:\/\/gl\.wt\/|\bgl\.wt\/\d+/i.test(val)) return;
        if (/ph\.wt\/\d+/i.test(val) && !normKey.includes('http://ph.wt/')) return;
        const sep = normKey.indexOf('\x02');
        const normBody = (sep > 0 && sep <= 6) ? normKey.slice(sep + 1) : normKey;
        if (!normBody || val.trim() === normBody) return;
        for (let i = 0; i < EN_SYSTEM_TEMPLATES.length; i++) {
            if (normBody.includes(EN_SYSTEM_TEMPLATES[i])) return;
        }

        const prev = entries.get(normKey);
        if (!prev) {
            entries.set(normKey, { key: normKey, val, hits, day, bestSingleHits: hits });
        } else {
            prev.hits += hits;
            if (day > prev.day || (day === prev.day && hits > prev.bestSingleHits)) {
                prev.val = val;
                prev.day = day;
                prev.bestSingleHits = hits;
            }
        }
    }

    let rawDictCount = 0;
    let rawCacheCount = 0;

    for (const filePath of validInputs) {
        const src = fs.readFileSync(filePath, 'utf8');

        // Parse WoWTranslateDict entries (user-curated -> high priority hits=9999, day=999999)
        const dictBlock = extractTopLevelBlock(src, 'WoWTranslateDict');
        if (dictBlock) {
            const reDict = /\["((?:[^"\\]|\\.)*)"\]\s*=\s*"((?:[^"\\]|\\.)*)"/g;
            let m;
            while ((m = reDict.exec(dictBlock)) !== null) {
                rawDictCount++;
                addEntry(unescapeLuaString(m[1]), unescapeLuaString(m[2]), 9999, 999999);
            }
        }

        // Parse WoWTranslateCache entries:
        // Supports WoW 1.12.1 explicit indices [1] = "...", [2] = hits, [3] = day AND compact { "...", hits, day }
        const cacheBlock = extractTopLevelBlock(src, 'WoWTranslateCache');
        if (cacheBlock) {
            const reTbl = /\["((?:[^"\\]|\\.)*)"\]\s*=\s*\{\s*(?:\[1\]\s*=\s*)?"((?:[^"\\]|\\.)*)"\s*,(?:\s*--[^\r\n]*)?\s*(?:\[2\]\s*=\s*)?(\d+)(?:\s*,(?:\s*--[^\r\n]*)?\s*(?:\[3\]\s*=\s*)?(\d+))?/g;
            let m;
            while ((m = reTbl.exec(cacheBlock)) !== null) {
                rawCacheCount++;
                const hits = parseInt(m[3], 10) || 1;
                const day = m[4] ? parseInt(m[4], 10) : 0;
                addEntry(unescapeLuaString(m[1]), unescapeLuaString(m[2]), hits, day);
            }

            // Legacy string-value fallback: ["key"] = "translation",
            const reLegacy = /^\s*\["((?:[^"\\]|\\.)*)"\]\s*=\s*"((?:[^"\\]|\\.)*)"\s*,/gm;
            while ((m = reLegacy.exec(cacheBlock)) !== null) {
                rawCacheCount++;
                addEntry(unescapeLuaString(m[1]), unescapeLuaString(m[2]), 1, 0);
            }
        }
    }

    const sorted = [...entries.values()]
        .filter((e) => e.hits >= opts.minHits)
        .sort((a, b) => b.hits - a.hits || b.day - a.day || (a.key < b.key ? -1 : 1))
        .slice(0, opts.maxEntries);

    const buckets = Array.from({ length: 64 }, () => '\n');
    for (const e of sorted) {
        const idx = bucketIndex(e.key) - 1;
        buckets[idx] += `${e.key}\x01${e.val}\n`;
    }

    const lines = [
        '-- WoWTranslate_SharedDict.lua',
        '-- Generated offline by tools/build_shared_dict.js (64 Packed String Buckets).',
        '-- Ultra-low-RAM community phrasebook: 64 GC strings, 0 allocations on miss.',
        '',
        'local strbyte = string.byte',
        'local strlen  = string.len',
        'local strfind = string.find',
        'local strsub  = string.sub',
        'local mmod    = math.mod',
        '',
        'WoWTranslate_SharedDict = WoWTranslate_SharedDict or {}',
        `WoWTranslate_SharedBucketTotal = ${sorted.length}`,
        'WoWTranslate_SharedBuckets = {',
    ];
    for (let i = 0; i < 64; i++) {
        const content = buckets[i].length > 1 ? escapeLuaString(buckets[i]) : '';
        lines.push(`    [${i + 1}] = "${content}",`);
    }
    lines.push('}');
    lines.push('');
    lines.push('function WoWTranslate_SharedBucketIndex(s)');
    lines.push('    local len = strlen(s)');
    lines.push('    local h = len');
    lines.push('    for i = 1, len do');
    lines.push('        h = mmod(h * 33 + strbyte(s, i), 65521)');
    lines.push('    end');
    lines.push('    return mmod(h, 64) + 1');
    lines.push('end');
    lines.push('');
    lines.push('function WoWTranslate_SharedGet(key)');
    lines.push('    if not key or key == "" then return nil end');
    lines.push('    if type(WoWTranslate_SharedDict) == "table" and WoWTranslate_SharedDict[key] then');
    lines.push('        return WoWTranslate_SharedDict[key]');
    lines.push('    end');
    lines.push('    local buckets = WoWTranslate_SharedBuckets');
    lines.push('    if not buckets then return nil end');
    lines.push('    local bucket = buckets[WoWTranslate_SharedBucketIndex(key)]');
    lines.push('    if not bucket or bucket == "" then return nil end');
    lines.push('    local pos = 2');
    lines.push('    while true do');
    lines.push('        local s, e = strfind(bucket, key, pos, true)');
    lines.push('        if not s then return nil end');
    lines.push('        if strbyte(bucket, s - 1) == 10 and strbyte(bucket, e + 1) == 1 then');
    lines.push('            local valStart = e + 2');
    lines.push('            local valEnd = strfind(bucket, "\\n", valStart, true)');
    lines.push('            if valEnd then return strsub(bucket, valStart, valEnd - 1) end');
    lines.push('            return strsub(bucket, valStart)');
    lines.push('        end');
    lines.push('        pos = s + 1');
    lines.push('    end');
    lines.push('end');
    lines.push('');

    fs.writeFileSync(opts.out, lines.join('\n'), 'utf8');
    const outBytes = fs.statSync(opts.out).size;
    console.log(`Read ${validInputs.length} file(s): ${rawDictCount} dict + ${rawCacheCount} cache raw rows -> ${entries.size} unique normalized -> ${sorted.length} exported across 64 packed buckets (${(outBytes / 1024).toFixed(1)} KB).`);
}

if (require.main === module) {
    buildFromSavedVariables(parseArgs(process.argv));
}

module.exports = { normalizeCacheKey, bucketIndex, escapeLuaString, unescapeLuaString };
