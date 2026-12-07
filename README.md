# WoWTranslate

<p align="center">
  <strong>Real-time chat translation & Hub v3 ecosystem for World of Warcraft 1.12 / Turtle WoW</strong><br>
  Break the language barrier on multilingual, cross-faction WoW 1.12 servers
</p>

<p align="center">
  <img src="https://img.shields.io/badge/WoW-1.12-blue" alt="WoW 1.12">
  <img src="https://img.shields.io/badge/version-2.2-green" alt="Version 2.2">
  <img src="https://img.shields.io/badge/Lua-5.0%20Strict-orange" alt="Lua 5.0 Strict">
</p>

This is a fork of [sanjaygbhat/wow-translate](https://github.com/sanjaygbhat/wow-translate) (original authors: belthazor and the WoWTranslate team). It preserves the original feature set while adding a **Hub v3 public API** for companion addons (`DifficultBulletinBoard`, `Meeting`, `XyTracker`), a **zero-allocation `O(textLen)` integer UTF-8 Prefix Bucket Index**, expanded Vanilla/Classic/Turtle WoW multi-language glossaries (`EN`, `KO`, `ES`, `ZH`), a persistent item-name store, a ranked self-pruning cache, and a user dictionary.

Fully compatible with [WoW-CNLocale](https://github.com/paokkerkir/WoW-CNLocale) and cross-faction realms.

---

## Client Mods

| Mod | Role | Notes |
|---|---|---|
| `WoWTranslate.dll` (pre-built, attached to each [GitHub Release](../../releases/latest)) | **Required** | Performs the HTTP translation request off the game thread and exposes it to Lua through `UnitXP("WoWTranslate", ...)`. Must be loaded by a DLL launcher such as VanillaFixes. |
| **[ClassicAPI](https://github.com/brues-code/ClassicAPI)** | **Optional** | Uses `C_PlayerCache.GetPlayerInfoByName`, `GetCurrentChatGUID`, and `GetPlayerInfoByGUID` for cross-faction class colors; `C_Item.RequestLoadItemDataByID` for faster item-link cache warmup; `IsChatAFK()` for AFK detection; `GameTooltip:GetUnit()` for accurate unit tooltip checks; and zero-alloc `C_NamePlate.GetNamePlates(false, buf)` for nameplate translation. Falls back cleanly to stock 1.12 APIs when absent. |

No other client DLL mod (SuperWoW, Nampower, UnitXP SP3, VanillaHelpers, WeirdUtils) is required or called by this addon.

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
| **Hub v3 Ecosystem API & Callback Fan-Out** | Single-pass `WoWTranslate_ResolveOrQueue`, `WoWTranslate_LookupSync`, `WoWTranslate_ReconstructMessage`, `WoWTranslate_TranslateItemLinks`, and `WoWTranslate_RegisterCallback` / `WoWTranslate_UnregisterCallback("ON_TRANSLATED", fn)`. Deduplicates in-flight requests by `(fromLang, toLang, text)` **before** queue capacity checks and fans out callbacks to all waiting companion addons (`DBB2`, `Meeting`) at zero extra DLL slots, with a multi-ChatFrame guard preventing duplicate chat posts. |
| **Zero-Alloc `O(textLen)` Prefix Bucket Index** | Replaces linear glossary/item scanning with integer UTF-8 lead-codepoint prefix buckets (`1–4` bytes), `nextByte` + `lastByte` + `minLen` prefiltering, Latin & Hangul Word-Start Skip, localized Lua 5.0 stdlib, and zero-closure/zero-temp-table reconstruction across `ItemNames` (`133.3×` fewer `strsub` allocations), `Glossary` (`~25×` faster), `Glossary_Langs`, and `OutGlossary`. |
| **Expanded Multi-Language Vanilla / Turtle WoW Glossaries** | Zero-duplicate curated tables: **`1,894`** `ZH → EN`, **`666`** `ZH → KO`, **`335`** `KO → EN`, **`659`** `ZH → ES`, **`306`** `ES → EN`, and **`667`** `EN → ZH` entries covering PvE/Raid mechanics, Turtle WoW 1.18 dungeons/raids, PvP/BGs, consumables, enchants, GDKP, trade, and Hardcore slang. |
| **Collision-Free Boundary & Placeholder Engines** | Multi-script `IsFullyTranslatedForTarget`, 1- & 2-syllable Korean Hangul particle boundary engine (`HasHangulWordViolation`), UTF-8 accented Spanish `LowerLatinUTF8` / `HasLatinWordNeighbor`, context-safe numeric slang (`88`, `110`, `666`, `999`, `11`), `X=Y[T/H/N/D]` role slots, `"SR"` partial-skip (preserving Soft Reserve), and case/space/SOV-order-safe `http://ph.wt/N` & `http://gl.wt/N` restoration. |
| **Persistent & Bundled Item Database** | Remembers seen item names across sessions (`WoWTranslateItemNames`) and bundles **`6,109`** `WoWTranslate_ItemEN` + **`5,834`** `WoWTranslate_ItemZH` entries synced from AtlasLoot Turtle WoW Edition for instant item-link and plain-text Chinese item resolution even after a `WDB` wipe. |
| **Ranked Self-Pruning Cache & User Dictionary** | Tracks hit count and recency (`hits / (1 + ageInDays / 7)`), prunes stale entries at login, caches reverse pairs for your own outgoing messages, and supports `/wt recent` + `/wt fix <n> <text>` / `/wt dict` overrides plus an optional `WoWTranslate_SharedDict.lua` layer. |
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
| `/wt status` | Show DLL status, queue state, and last callback error |
| `/wt debug` / `/wt log` / `/wt clearlog` | Toggle and inspect debug tracing |

---

## What changed compared to the original

| Area | Original (1.5) | This fork (2.2 + Hub v3) |
|------|----------------|--------------------------|
| **Glossary & Item Matching** | Linear `O(N)` key scan sorting every call; no plain-text item index. | Zero-alloc `O(textLen)` integer UTF-8 Prefix Bucket Index (`~25×` faster glossary, `133.3×` fewer `strsub` allocations in `ItemNames`), `1,894` `ZH→EN` + `KO`/`ES` glossaries, `6,109` EN / `5,834` ZH items. |
| **Companion Addon Synergy** | None (other addons duplicated DLL calls or hooked `SendChatMessage`). | Hub v3 API (`ResolveOrQueue`, `LookupSync`, `ReconstructMessage`, `TranslateItemLinks`, `ON_TRANSLATED` push bus, `dedup_attached` fan-out, `"LOW"` priority queue). |
| **Target Languages & Accuracy** | English-only glossary; no Hangul/Spanish boundary guards; `ph.wt/1` broke `ph.wt/10` on SOV reorder. | Dedicated `ZH→KO`, `KO→EN`, `ZH→ES`, `ES→EN` glossaries, target-scoped cache keys, multi-script `IsFullyTranslatedForTarget`, 1–2 syllable Hangul particle rules, accented Spanish boundaries, greedy SOV-safe placeholder restore. |
| **Cache & Dictionary** | Unbounded exact-match cache; static glossary only. | Ranked self-pruning cache (`8,000 → 6,000`), user dictionary (`/wt fix`, `/wt dict`), shared dictionary layer, reverse pairs for outgoing messages, persistent `WoWTranslateItemNames`. |
| **Stability & Lua 5.0** | Pipe-truncated results, C++ Frame leaks on poll/retry, `pcall(function())` closures per tick. | Pipe-safe last-delimiter parsing, persistent frames, zero-closure `pcall(UnitXP, ...)`, strict Lua 5.0 compliance, multi-ChatFrame dedup guard. |

### Public API (Hub v3)

| Function | Description |
|----------|-------------|
| `WoWTranslate_ResolveOrQueue(rawText, callback, priority)` | Single-pass sync + async resolver. Returns `(syncText, status)` immediately on cache/glossary hit (saving glossary hits with `quiet = true`), or queues a priority-aware DLL request with `dedup_attached` callback fan-out and returns `(nil, status)`. |
| `WoWTranslate_LookupSync(rawText, targetLang?)` | Synchronous lookup against target-scoped cache and exact/full-coverage glossaries. |
| `WoWTranslate_TranslateExternal(rawText, callback, priority)` | Backward-compatible Hub v2 wrapper over `WoWTranslate_ResolveOrQueue`. |
| `WoWTranslate_ReconstructMessage(rawText, translatedWithPlaceholders)` | Restores `|H...|h` hyperlinks from `rawText` into `http://ph.wt/N` payloads (e.g., from `ON_TRANSLATED`). |
| `WoWTranslate_TranslateItemLinks(str, targetLang?)` | Translates `|Hitem:...|h` links (`ItemEN`-first for English so `zhCN` clients still resolve EN names), bracketed `[Item]` text, and mixed link + CN abbreviation strings. |
| `WoWTranslate_RegisterCallback("ON_TRANSLATED", fn)` / `WoWTranslate_UnregisterCallback(...)` | Subscribes/unsubscribes `fn(rawText, translated, targetLang)` to completed cache saves with snapshot-safe dispatch. |
| `WoWTranslate_API.Translate(text, callback, fromLang, priority)` | Priority-aware async DLL transport (`"HIGH"`, `"NORMAL"`, `"LOW"`) with `(fromLang, toLang, text)` dedup fan-out checked before queue limits. |
| `WoWTranslate_PrepareOutgoing(msg, callback)` / `WoWTranslate_SendRaw(...)` | Outgoing translation and hook-bypassing chat send helpers. |

---

## Credits

- Original WoWTranslate: belthazor and the WoWTranslate team ([sanjaygbhat/wow-translate](https://github.com/sanjaygbhat/wow-translate)).
- Kaomoji skip list sourced from TwitchEmotes+ (`Data/Kaomoji.lua`).
- DLL hooking uses [MinHook](https://github.com/TsudaKageyu/minhook).
- Item tables generated from AtlasLoot (Turtle WoW Edition) and its zhCN fork.

## License

See [LICENSE](LICENSE).
