# WoWTranslate

<p align="center">
  <strong>Real-time chat translation & Hub v3.4 ecosystem for World of Warcraft 1.12 / Turtle WoW</strong><br>
  Break the language barrier on multilingual, cross-faction WoW 1.12 servers
</p>

<p align="center">
  <img src="https://img.shields.io/badge/WoW-1.12-blue" alt="WoW 1.12">
  <img src="https://img.shields.io/badge/version-2.2-green" alt="Version 2.2">
  <img src="https://img.shields.io/badge/Lua-5.0%20Strict-orange" alt="Lua 5.0 Strict">
</p>

This is a fork of [sanjaygbhat/wow-translate](https://github.com/sanjaygbhat/wow-translate) (original authors: belthazor and the WoWTranslate team). It preserves the original feature set while adding a **Hub v3.4 public API** (`WoWTranslate_Hub`) for companion addons (`DifficultBulletinBoard`, `Meeting`, `XyTracker`, `AutoMessage`), an **Adaptive Token-Bucket Pacer & Multi-Request HTTP Micro-Batcher**, a **zero-allocation `O(textLen)` integer UTF-8 Prefix Bucket Index**, a **Two-Tier Session RAM + Disk Cache**, expanded Vanilla/Classic/Turtle WoW multi-language glossaries (`EN`, `KO`, `ES`, `ZH`), a persistent item-name store, and a user dictionary.

Fully compatible with [WoW-CNLocale](https://github.com/paokkerkir/WoW-CNLocale) and cross-faction realms.

---

## Client Mods

| Mod | Role | Notes |
|---|---|---|
| `WoWTranslate.dll` (pre-built, attached to each [GitHub Release](../../releases/latest)) | **Required** | Performs the HTTP translation request off the game thread and exposes it to Lua through `UnitXP("WoWTranslate", ...)`. Must be loaded by a DLL launcher such as VanillaFixes. |
| **[ClassicAPI](https://github.com/brues-code/ClassicAPI)** | **Optional** | Uses `C_PlayerCache.GetPlayerInfoByName`, `GetCurrentChatGUID`, and `GetPlayerInfoByGUID` for cross-faction class colors; `C_Item.RequestLoadItemDataByID` for faster item-link cache warmup; `IsChatAFK()` for AFK detection; `GameTooltip:GetUnit()` for accurate unit tooltip checks; `C_NamePlate.GetNamePlates(false, buf)` for zero-alloc nameplate translation; `table.wipe` for zero-GC scratch arrays; `C_Timer.NewTicker` for zero-`OnUpdate` 60s DLL health checks; `C_Profiling` (`GetAddOnMemoryUsage` / `GetAddOnCPUUsage`) in `/wt prof`; and `v1.26.2+` `ScrollingMessageFrame:TransformMessages` + `GetMessageInfo` for zero-delay in-place `Replace Mode` (preserving chronological line order, scroll offset, and `pfUI` timestamps) and live in-chat `/wt fix` rewriting. Falls back cleanly to stock 1.12 APIs when absent. |
| **[UnitXP SP3](https://codeberg.org/konaka/UnitXP_SP3)** | **Optional** | Uses `UnitXP("version", "tag")` and `UnitXP("gameLocale", "")` in `/wt status` for diagnostics when installed alongside `WoWTranslate.dll`. |

No other client DLL mod (SuperWoW, Nampower, VanillaHelpers, WeirdUtils) is required or called by this addon.

**Compatibility note:** `WoWTranslate.dll` hooks the same `UnitXP` Lua entry point that UnitXP SP3 extends. If translations stop while both are loaded, change their order in `dlls.txt`.

---

## Features

### Original features (kept)

| Feature | Description |
|---------|-------------|
| **Multi-language** | Chinese, Japanese, Korean, Russian, Spanish ↔ English (and `ZH → KO/ES`) |
| **WoW glossary** | Curated Vanilla / Classic / Turtle WoW terminology translated accurately |
| **Outgoing translation** | Type in English, send in Chinese (or other configured target languages) |
| **Hyperlink safe** | Player names, item links, and quest links remain clickable and are translated |
| **Per-channel filtering** | Choose exactly which incoming and outgoing channels are translated (`/wt chan`) |
| **AFK auto-pause** | Automatically pauses translation while you are AFK |
| **Minimap button** | One-click access to settings |

### Added in this fork

| Feature | Description |
|---------|-------------|
| **Hub v3.4 Ecosystem API, Pacer & Micro-Batcher** | Structured `WoWTranslate_Hub` (`VERSION = 3.4`) facade + unified single-pass `WoWTranslate_ResolveOrQueue(rawText, cb, priority, scopeId, targetLang)` shared across Live Chat, LFT, and companion addons; `DLL_INFLIGHT_MAX = 1` + 4-tier Priority Queue (`CRITICAL` 0ms Outgoing > `HIGH` Whisper/Party/Raid/BG > `NORMAL` World > `LOW` Names/DBB2/Meeting/XyTracker/LFT); **Adaptive Token-Bucket Pacer** (`6.0` burst, `1.6/s` refill, `2.5` reserved for live chat); **Multi-Request HTTP Micro-Batching** (`2–4` short items → `1` HTTPS call via `http://sp.wt/N` with per-subitem dedup & 100% safe solo fallback); C++ `"error|..."` return guard; 5th-arg `templateKey` fan-out on `ON_TRANSLATED`; and per-scope API telemetry in `/wt status`. |
| **Zero-Alloc `O(textLen)` Prefix Bucket Index & Lazy Tables** | Replaces linear glossary/item scanning with integer UTF-8 lead-codepoint prefix buckets (`1–4` bytes), `nextByte` + `lastByte` + `minLen` prefiltering, pure-ASCII lowercase/UPPERCASE expansion for hybrid `CJK + ASCII` keys (safe under `CNLocale.dll` ACP 936), Latin & Hangul Word-Start Skip, pooled scratch arrays (`table.wipe` fast-path), manual Lua 5.0-safe array shifting, and lazy on-demand table builders for `WoWTranslate_Glossary_Langs.lua` (8 language tables) and `WoWTranslate_OutGlossary.lua` (~1 MB+ RAM saved when unused). |
| **Expanded Multi-Language Vanilla / Turtle WoW Glossaries** | Zero-duplicate curated tables: **`2,138`** `ZH → EN`, **`880`** `ZH → KO`, **`335`** `KO → EN`, **`893`** `ZH → ES`, **`306`** `ES → EN`, **`683`** `EN → ZH`, and **`27`** `EN → KO/ES` entries (synced with AtlasLoot v4.2.3 & mined from 155+ MB of live logs). |
| **Collision-Free Boundary, Preprocessing & Placeholder Engines** | Full-width ASCII (`U+FF01..U+FF5E`, `U+3000`) normalization, raid/SR/slot shorthands (`10人`→`10-man`, `XY+N`/`许+N`/`许愿+N`/`愿+N`→`SR+N`, `4=T`, `4等1`), lightweight `ES → EN` detection, SVO adjacent `gl.wt/N` merging (`EN`/`ES` only), Google MT noun-inversion recovery (`gl.wt/Team 3`), dropped-placeholder collapse fallback (`directText`), JSON escape cleanup (`\u003d`, `\u200b`), addon-protocol & English system/Hardcore-Inferno template filters, and UTF-8 + colored/uncolored hyperlink-safe `TruncateChatSafe(255)`. |
| **Persistent & Bundled Item Database** | Remembers seen item names across sessions (`WoWTranslateItemNames`) and bundles **`6,174`** `WoWTranslate_ItemEN` + **`5,872`** `WoWTranslate_ItemZH` entries synced from AtlasLoot v4.2.3 Turtle WoW Edition for instant item-link and plain-text Chinese item resolution even after a `WDB` wipe. |
| **Two-Tier Cache, 64-Bucket SharedDict & User Dictionary** | Hyperlink-agnostic, spam-normalized `plainText` cache keys (`"卖 [Item A] 50G"` and `"卖 [Item B] 50G"` share 1 entry while preserving `rawText` for `ON_TRANSLATED`); Tier-1 flattened `O(1)` 2,000-slot Session RAM ring (3 parallel tables, zero per-entry sub-tables) promotes to Tier-2 `SavedVariables` Disk (`4,000 → 3,000`) only on repeat hits after `> 2.0s` (pure-glossary hits stay in RAM only); pre-bundled read-only **64 Packed String Buckets** `WoWTranslate_SharedDict.lua` (**`3,500`** high-frequency community phrases in `576.3 KB`, `O(1)` DJB2-mod-65521 lookup, zero-alloc on miss) built offline via `tools/build_shared_dict.js`; plus normalized `/wt recent` + `/wt fix` / `/wt dict` overrides with full multi-language `burstMemo` invalidation. |
| **Priority Queue & Stability Hardening** | `"HIGH"` / `"NORMAL"` / `"LOW"` priority (reserving 1 slot for live chat), zero-closure `pcall(UnitXP, ...)`, `O(1)` `GetPendingCount()`, `ClearPending()` fan-out cleanup, persistent `pollFrame` (no C++ Frame leaks), pipe-safe DLL result parsing, kaomoji skip, and BigWigs-safe outgoing hooks. |

---

## How a message is resolved

```
user dictionary → target-scoped cache → shared dictionary → O(textLen) glossary + items → DLL translation service
    (yours)            (ranked)            (read-only)              (instant)                   (last resort)
```

---

## Usage

### Commands

| Command | Description |
|---------|-------------|
| `/wt show` / `/wt hide` | Open / close the configuration panel |
| `/wt on` / `/wt off` | Enable / disable incoming translation |
| `/wt outgoing [on\|off]` | Toggle outgoing translation |
| `/wt chan` / `/wt outchannel [type]` | Configure per-channel incoming / outgoing translation rules |
| `/wt prefix <text>` | Set the outgoing message prefix |
| `/wt dict` | Show dictionary and cache sizes |
| `/wt recent` | List the last translated lines |
| `/wt fix [n] <your translation>` | Save your own translation for recent line `n` (default 1) to the user dictionary |
| `/wt dict add <text> = <translation>` | Add or replace a user dictionary entry |
| `/wt dict del <text>` | Remove a user dictionary entry |
| `/wt clearcache` | Clear the translation cache and item-name store (keeps user dictionary) |
| `/wt reset` | Recover pending queue & backoff if translations stall |
| `/wt status` | Show DLL status, Session RAM vs Saved Disk cache, queue state, active mods (`ClassicAPI` / `UnitXP`), and last callback error |
| `/wt prof` | Show live ClassicAPI `C_Profiling` RAM (KB) & CPU (ms) across `WoWTranslate`, `DifficultBulletinBoard`, `Meeting`, and `XyTracker` |
| `/wt debug` / `/wt log` / `/wt clearlog` | Toggle and inspect debug tracing |

---

## What changed compared to the original

| Area | Original (1.5) | This fork (2.2 + Hub v3.4) |
|------|----------------|----------------------------|
| **Glossary & Item Matching** | Linear `O(N)` key scan sorting every call; no plain-text item index. | Zero-alloc `O(textLen)` integer UTF-8 Prefix Bucket Index (`~25×` faster glossary, `133.3×` fewer `strsub` allocations in `ItemNames`), lazy on-demand builders for `Glossary_Langs` & `OutGlossary`, `2,138` `ZH→EN` + `880` `ZH→KO` + `893` `ZH→ES` glossaries, `6,174` EN / `5,872` ZH items. |
| **Companion Addon Synergy** | None (other addons duplicated DLL calls or hooked `SendChatMessage`). | Hub v3.4 API (`WoWTranslate_Hub` facade, `ResolveOrQueue` with `targetLang`, Token-Bucket Pacer, `2–4` item HTTP Micro-Batching, `ON_TRANSLATED` 5th-arg `templateKey` fan-out + live `/wt fix`, `SaveReversePair`, per-scope `/wt status` telemetry, multi-callback `CancelScope`). |
| **Target Languages & Accuracy** | English-only glossary; no Hangul/Spanish boundary guards; `ph.wt/1` broke `ph.wt/10` on SOV reorder. | Dedicated `ZH→KO`, `KO→EN`, `ZH→ES`, `ES→EN` glossaries, target-scoped cache keys, multi-script `IsFullyTranslatedForTarget`, 1–2 syllable Hangul particle rules, accented Spanish boundaries, greedy SOV-safe placeholder restore. |
| **Cache & Dictionary** | Unbounded exact-match cache; static glossary only. | Two-Tier Cache (flattened 2,000-slot Session RAM ring + `4,000 → 3,000` ranked Disk), pre-bundled 64-Bucket Packed `WoWTranslate_SharedDict.lua` (`3,500` phrases, `576.3 KB`) + `tools/build_shared_dict.js`, user dictionary (`/wt fix`, `/wt dict`), reverse pairs for outgoing messages, persistent `WoWTranslateItemNames`. |
| **Stability & Lua 5.0** | Pipe-truncated results, C++ Frame leaks on poll/retry, `pcall(function())` closures per tick. | Pipe-safe last-delimiter parsing, persistent frames, deadlock-free `luaQueue` backoff drain & 30s timeout, zero-closure `pcall(UnitXP, ...)`, strict Lua 5.0 compliance, multi-ChatFrame dedup guard. |

### Public API (Hub v3.4 — `WoWTranslate_Hub`)

| Function | Description |
|----------|-------------|
| `WoWTranslate_Hub` | Structured facade table (`VERSION = 3.4`) exposing all Hub entry points (`ResolveOrQueue`, `LookupSync`, `ReconstructMessage`, `TranslateItemLinks`, `GetCacheKeyForTarget`, `PrepareOutgoing`, `SendRaw`, `SaveReversePair`, `RegisterCallback`, `UnregisterCallback`, `CancelScope`, `GetStats`, `GetRateLimitInfo`, `IsAvailable`) while preserving all legacy global functions. |
| `WoWTranslate_API.GetStats()` | Returns live Hub v3.4 telemetry (`httpCalls`, `logicalItems`, `httpSavedByBatch`, `dedupHits`, `byScope`, `tokens`, `maxTokens`, `inFlight`, `queued`). |
| `WoWTranslate_ResolveOrQueue(rawText, callback, priority, scopeId, targetLang)` | Single-pass sync + async resolver shared with Live Chat and LFT (`burstMemo` + `ES → EN` enabled). Returns `(syncText, status)` immediately on cache/glossary hit, or queues a priority-aware DLL request with `dedup_attached` fan-out and optional `targetLang` override (`"en"`/`"ko"`/`"es"`/`"zh"`). |
| `WoWTranslate_API.CancelScope(scopeId)` | Prunes pending pre-DLL `luaQueue` callbacks belonging to `scopeId`, promotes remaining subscribers from other scopes, stops polling if idle, and notifies cancelled callbacks with `(nil, "cancelled")` so spokes release `inFlight` counters cleanly. |
| `WoWTranslate_SharedGet(key)` | `O(1)` zero-alloc-on-miss lookup against the 64 Packed String Buckets in `WoWTranslate_SharedDict.lua` (falls back to legacy table entries if present). |
| `WoWTranslate_LookupSync(rawText, targetLang?)` | Synchronous lookup against target-scoped cache and exact/full-coverage glossaries. |
| `WoWTranslate_TranslateExternal(rawText, callback, priority, scopeId?, targetLang?)` | Backward-compatible Hub v2 wrapper over `WoWTranslate_ResolveOrQueue`. |
| `WoWTranslate_ReconstructMessage(rawText, translatedWithPlaceholders)` | Restores `|H...|h` hyperlinks from `rawText` into `http://ph.wt/N` payloads (e.g., from `ON_TRANSLATED`). |
| `WoWTranslate_TranslateItemLinks(str, targetLang?)` | Translates `|Hitem:...|h` links (`ItemEN`-first for English so `zhCN` clients still resolve EN names), bracketed `[Item]` text, and mixed link + CN abbreviation strings. |
| `WoWTranslate_RegisterCallback("ON_TRANSLATED", fn)` / `WoWTranslate_UnregisterCallback(...)` | Subscribes/unsubscribes `fn(rawText, translated, targetLang, reconstructed, templateKey)` to completed cache saves and live `/wt fix` / `/wt dict add` overrides with snapshot-safe dispatch and template fan-out. |
| `WoWTranslate_API.Translate(text, callback, fromLang, priority, scopeId, toLang?)` | Priority-aware async DLL transport (`"HIGH"`, `"NORMAL"`, `"LOW"`) with `(fromLang, toLang, text)` dedup fan-out checked before queue limits, optional `scopeId` cancellation, and explicit `toLang` override. |
| `WoWTranslate_PrepareOutgoing(msg, callback)` / `WoWTranslate_SendRaw(...)` | Outgoing translation (`0ms` offline short-circuit on exact outgoing glossary hits) and hook-bypassing chat send helpers. |
| `WoWTranslate_SaveReversePair(sentMsg, originalMsg)` | Stores both full and prefix-stripped normalized reverse cache keys (preserving hyperlink placeholders) so echoed outgoing messages resolve directly from cache without a DLL call. |

---

## Credits

- Original WoWTranslate: belthazor and the WoWTranslate team ([sanjaygbhat/wow-translate](https://github.com/sanjaygbhat/wow-translate)).
- Kaomoji skip list sourced from TwitchEmotes+ (`Data/Kaomoji.lua`).
- DLL hooking uses [MinHook](https://github.com/TsudaKageyu/minhook).
- Item tables generated from AtlasLoot (Turtle WoW Edition) and its zhCN fork.

## License

See [LICENSE](LICENSE).
