# GTA IV PC modding: tools, scripting, compatibility, technical limits (status at 25 Dec 2026)

Evidence labels used below:
- **[V]** = read directly by the researcher (repository files, git tags/commit dates, source code, GitHub release pages).
- **[S]** = known only through search-engine extracts of the page; the page itself was blocked by the network proxy. Exact wording should be rechecked.
- **[F]** = forum / single-modder claim, not independently confirmed.

Nothing was tested in the game. "Gillian's guide" = the community GTA IV Modding Guide, read from its GitHub source (last commit 25 Dec 2026).

## 1. Which script framework, on which game version, and does it live with FusionFix?

### Takeaway
The old rule "you must downgrade to script GTA IV" is no longer true. Complete Edition (CE) 1.2.0.59 now has at least four scripting routes (CLEO Redux, a CE fork of ScriptHookDotNet, LuaModLoader, SCO Studio), and a very new unofficial IV-SDK .NET port. The official IV-SDK .NET, technically the richest C# option, still needs 1.0.7.0/1.0.8.0, where FusionFix is only partially supported.

### Cited Findings

**Summary table**

| Framework | Language | Game versions | Last release / activity | Status |
|---|---|---|---|---|
| CLEO Redux | JavaScript / TypeScript | CE 1.2.0.43 and 1.2.0.59 only | 1.6.0, 28 Nov 2026 | Active |
| ScriptHookDotNet (HazardX original) | C# / VB.NET | older builds | last tag 21 Feb 2019 | Abandoned |
| ScriptHookDotNet, Tomasak fork | C# / VB.NET | CE 1.2.0.59 | Aug 2024 | Works on CE per guide, dormant |
| IV-SDK .NET (ClonkAndre, official) | C# / VB.NET | 1.0.7.0, 1.0.8.0 only | 1.9.1, 5 Jun 2025 | No release for 18 months |
| IV-SDK .NET CE port (Nexus 1962, unofficial) | C# | CE 1.2.0.59 | around mid-Dec 2026, beta [S] | Too new to rely on |
| LuaModLoader (Nexus 1313) | Lua | CE 1.2.0.59 | v1.2.0 [S] | Recent; API was fully renamed in 1.2.0 |
| SCO Studio | C-like, compiled to native .sco | GTA IV + both episodes; limit plugin for 1.2.0.59 | 1.10.1, 13 Dec 2026 | Active, more advanced |
| iv-sdk (Zolika1351) | C++ (.asi) | 1.0.7.0, 1.0.8.0 EFIGS | last commit 18 Aug 2023 | Dormant; not for beginners |
| ScriptHook (Aru) 0.5.1 | C++ (.asi) | 1.0.7.0 / EFLC 1.1.2.0; CE via add-on | legacy | Dependency for old mods |

**CLEO Redux**
- [V] Scripting runtime for JavaScript and TypeScript; a script is a `.js` file dropped in the `cleo` folder — [CLEO Redux README](https://github.com/cleolibrary/CLEO-Redux)
- [V] Supported GTA IV builds: "The Complete Edition (1.2.0.43, 1.2.0.59)" — [introduction.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/introduction.md). GTA IV support began in 1.0.0 (1 Jul 2022); 1.2.0.59 was added in 1.1.1 (14 Feb 2023) — [CHANGELOG](https://github.com/cleolibrary/CLEO-Redux/blob/master/CHANGELOG.md)
- [V] Version 1.6.0 (28 Nov 2026) improved hot-reload stability and fixed GTA IV commands that return several values including a vector (e.g. `GET_CLOSEST_ROAD`) — [CHANGELOG](https://github.com/cleolibrary/CLEO-Redux/blob/master/CHANGELOG.md)
- [V] It supports all commands native to the current game, callable by name through `native("COMMAND_NAME", ...)`; in GTA IV these are the native functions — [api.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/api.md)
- [V] Editing a script while the game runs reloads it; scripts restart when a save is loaded — [script-lifecycle.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/script-lifecycle.md). An IniFiles plugin reads/writes INI files — [installation-plugins.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/installation-plugins.md)
- [V] On GTA IV it loads through an ASI loader named `dinput8.dll` — [installation.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/installation.md)
- [V] The bundled examples mostly target GTA III/VC/SA; the "spawn Infernus" example has no GTA IV model ID — [example](https://github.com/cleolibrary/CLEO-Redux/blob/master/examples/spawn_infernus.ts)

**ScriptHookDotNet (SHDN)**
- [V] Original repository's last commit and release (1.7.1.7) are dated 21 Feb 2019; based on Aru's C++ Script Hook, MIT licence, runs scripts in any .NET language — [HazardX repo](https://github.com/HazardX/gta4_scripthookdotnet)
- [V] The Tomasak fork's last commit is "CE support, rain fix", 19 Aug 2024 — [Tomasak fork](https://github.com/Tomasak/gta4_scripthookdotnet)
- [V] Gillian's guide points to that fork for 1.2.0.59, and to a separate ScriptHook build plus ClonkAndre's SHDN 1.7.2.0 for "1.0.8.0 to older versions" — [mod-dependencies.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/mod-dependencies.md)

**IV-SDK .NET**
- [V] "Only works on GTA IV version 1.0.7.0 and 1.0.8.0 yet"; not everything from IV-SDK has been ported — [README](https://github.com/ClonkAndre/IV-SDK-DotNet)
- [V] The author would like to support newest versions but says "I can't do it alone" and asks for reverse engineers — [FAQ](https://github.com/ClonkAndre/IV-SDK-DotNet/blob/main/Documentation/FAQ.md)
- [V] Latest release 1.9.1, tag dated 5 Jun 2025; last development-branch commit 22 Jun 2025 — [releases](https://github.com/ClonkAndre/IV-SDK-DotNet/releases)
- [V] Since 1.2 it can also load compiled SHDN scripts (`.net.dll`), not raw `.cs`/`.vb` sources — [FAQ](https://github.com/ClonkAndre/IV-SDK-DotNet/blob/main/Documentation/FAQ.md)
- [V] Development needs Visual Studio 2019/2022, .NET Framework 4.7.2+ and basic C#; output is `Name.ivsdk.dll`. In-game console and manager can load/unload/reload scripts — [Getting started](https://github.com/ClonkAndre/IV-SDK-DotNet/blob/main/Documentation/Developer/Getting-Started-with-Scripts.md)
- [V] 1.9 lets scripts declare dependencies and reloads them automatically after loading saves or switching episodes; includes ImGui windows — [releases](https://github.com/ClonkAndre/IV-SDK-DotNet/releases)
- [S] An unofficial port for CE 1.2.0.59 was posted on Nexus roughly 12 days before the search; described elsewhere as an "Unofficial Beta" — [Nexus 1962](https://www.nexusmods.com/gta4/mods/1962), [dependency mention](https://www.nexusmods.com/gta4/mods/1860). An older comment saying IV-SDK .NET does not work on CE at all predates this port — [Nexus 1313](https://www.nexusmods.com/gta4/mods/1313?tab=posts)

**Lua, native SCO, C++**
- [S] LuaModLoader is designed for CE 1.2.0.59 (Steam/Rockstar), has an in-game editor on F6, and 1.2.0 "renames the whole Lua API", so older scripts/tutorials break — [Nexus 1313](https://www.nexusmods.com/gta4/mods/1313), [docs](https://zalgo-dev.github.io/LuaModLoader/)
- [V] SCO Studio reads the game's own `.sco` scripts as C-style code and compiles new ones; it installs by modifying `script.img` (backup kept) and says saves keep working with and without the script. Its search ("which game scripts use this native") is useful even when you write in another language — [SCO Studio](https://github.com/xexpoiiison/SCO-Studio)
- [V] SCO Studio cautions: only one main script at a time; GTA IV reserves room for 600 scripts and ships 388; with too many extra scripts the author saw unexplained crashes, and the game "sometimes closes within seconds of starting" — [SCO Studio](https://github.com/xexpoiiison/SCO-Studio)
- [V] iv-sdk (C++) states there are "no plans to support any other versions" beyond 1.0.7.0/1.0.8.0 — [iv-sdk](https://github.com/Zolika1351/iv-sdk)
- [S] Aru's ScriptHook 0.5.1 lists 1.0.7.0 and EFLC 1.1.2.0; CE works through `aCompleteEditionHook.asi`; 1.0.8.0 builds are third-party — [GTAForums](https://gtaforums.com/topic/390582-c-script-hook/), [AB Software](https://www.dev-c.com/gtaiv/scripthook/)
- No evidence was found of a current "Alice" Lua option; do not recommend it.

**FusionFix compatibility**
- [V] "Only The Complete Edition is fully supported"; 1.0.7.0/1.0.8.0 additionally need the Legacy Addon. "Multiplayer is not supported." — [FusionFix readme](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix)
- [V] Latest release v5.1.2, listed 15 Oct 2026 (tagged commit 8 Oct); the repository had commits on 21 Dec 2026, some for legacy versions — [releases](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)
- [V] Gillian's guide: on 1.0.8.0 FusionFix loses some fixes and gets no official support — [fusionfix.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/essential-modding/fusionfix.md)
- [V] One documented case (25 Oct 2026): Steam restored CE over a 1.0.8.0 mod stack and the mods silently stopped loading, because CE never loads an ASI loader named `xlive.dll`; ZolikaPatch 7.65 also refuses CE — [universal-modder note](https://github.com/rehan-remade/universal-modder/blob/main/knowledge/games/grand-theft-auto-iv/complete-edition-after-a-steam-re-update-1-0-8-0-mod-stack-s.md)

### Inferences
- **Recommended for two beginners: CE 1.2.0.59 + FusionFix + CLEO Redux (JavaScript).** Reasons: no downgrade, best FusionFix support, the only actively maintained multi-year CE framework, text files instead of compiling, hot reload. Weak points: fewer GTA IV examples and no high-level C# object model for IV.
- **Second choice if they prefer C#: CE + Tomasak's SHDN fork.** Large stock of old SHDN sample code, but an ageing base with no updates since 2024.
- **Choose 1.0.8.0 + IV-SDK .NET 1.9.1** only if they need its deeper hooks or a mod that depends on it, accepting reduced FusionFix coverage.
- Do not mix frameworks at first. FusionFix and CLEO Redux both rely on an ASI loader called `dinput8.dll`; one loader should serve both (inference, untested). SCO Studio's limit plugin uses the same filename and leaves another mod's file alone.

### Gaps
- No source explicitly confirms CLEO Redux + FusionFix 5.1.2 together. A 10-minute test with a "hello world" script should be step one.
- Nexus, GTAForums and LuaModLoader docs could not be opened; release dates and stability there are unverified.

## 2. Is downgrading required, how is it done, and what does it cost?

### Takeaway
Not required. It is an optional route for official IV-SDK .NET, old mods, GTA Connected and the original GFWL multiplayer. On a modest PC running FusionFix, staying on CE is the simpler default.

### Cited Findings
- [V] Gillian's guide prefers CE 1.2.0.59 for "the best singleplayer campaign experience", and 1.0.8.0 only for multiplayer, specific mods or play without DRM — [downgrading-the-game.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/downgrading/downgrading-the-game.md)
- [V] CE pros/cons per that guide: works out of the box, includes the episodes, best modern mod support; but needs Rockstar Games Launcher, and old mods are not guaranteed — [same](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/downgrading/downgrading-the-game.md)
- [V] 1.0.8.0 cons: reduced FusionFix, episodes only through mods. 1.0.4.0: "slightly better average FPS" but "awful framepacing", no episodes, little mod support — [same](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/downgrading/downgrading-the-game.md)
- [V] Tools: **Gillian's GTA IV Downgrade Utility** v4.0.0 (24 Dec 2026), to 1.0.8.0/1.0.7.0, backs up files and installs base mods — [repo](https://github.com/gillian-guide/GTAIVDowngradeUtilityWPF)
- [V] **ClonkAndre's GTA IV Downgrader** v2.2 (15 Jan 2025), from 1.2.0.30+ to 1.0.8.0/1.0.7.0/1.0.4.0, with optional backup and save conversion through GTASnP.com — [repo](https://github.com/ClonkAndre/GTAIVDowngrader)
- [V] On downgraded versions the episodes are restored with OpenPreCEPatch v1.2.1 (23 Nov 2026), open-source successor to ZolikaPatch — [repo](https://github.com/gillian-guide/IV.EFLC.OpenPreCEPatch), [guide](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/essential-modding/openprecepatch.md)
- [F/S] Steam users disagree on whether TLAD/TBoGT survive a downgrade — [Steam thread](https://steamcommunity.com/app/12210/discussions/0/3006682619654088501)
- [V] Radio downgrade is separate: more than 50 songs were removed in April 2018 — [downgrading/index.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/downgrading/index.md)

### Inferences
- Safe practice: duplicate the whole game folder, downgrade/mod only the copy, and back up saves. Steam verification/updates can silently restore CE.

### Gaps
- No controlled 1.0.8.0 vs CE performance benchmark was found here (performance is another researcher's scope).

## 3. What can scripts actually do, and where are the limits?

### Takeaway
Almost everything the original missions use is exposed as native functions: spawning, bodyguards, relationships, blips, driving/combat tasks, weapons, UI, money, police, cutscenes. The real limits are population pools, 32-bit memory, and the fact that custom mod data is not automatically part of the savegame.

### Cited Findings

**Capabilities.** [V] The CLEO/Sanny Builder GTA IV library (v0.108) holds 3,140 commands; all names below were found in it — [gta_iv.json](https://github.com/sannybuilder/library/blob/master/gta_iv/gta_iv.json). These entries prove a function exists, not that every one works on PC in single player.

| Need | Example natives in the library |
|---|---|
| Spawn people / cars | `CREATE_CHAR`, `CREATE_CHAR_INSIDE_CAR`, `CREATE_CAR`, `CREATE_CAR_GENERATOR` |
| Bodyguards / gangs | `CREATE_GROUP`, `SET_GROUP_MEMBER`, `SET_GROUP_LEADER`, `GET_GROUP_FORMATION`, `FIND_MAX_NUMBER_OF_GROUP_MEMBERS` |
| Friends / enemies | `SET_CHAR_RELATIONSHIP`, `SET_CHAR_RELATIONSHIP_GROUP`, `SET_RELATIONSHIP`, `ALLOW_GANG_RELATIONSHIPS_TO_BE_CHANGED_BY_NEXT_COMMAND` |
| Map markers | `ADD_BLIP_FOR_CHAR/CAR/COORD/RADIUS`, `ADD_BLIP_FOR_GANG_TERRITORY`, `CREATE_CHECKPOINT` |
| AI behaviour | `TASK_COMBAT`, `TASK_COMBAT_HATED_TARGETS_AROUND_CHAR`, `TASK_CAR_MISSION`, `TASK_CAR_DRIVE_TO_COORD`, `TASK_CAR_DRIVE_WANDER`, `TASK_FOLLOW_NAV_MESH_TO_COORD` |
| Weapons / pickups | `GIVE_WEAPON_TO_CHAR`, `CREATE_PICKUP`, `CREATE_MONEY_PICKUP` |
| UI | `DRAW_RECT`, `DISPLAY_TEXT_WITH_LITERAL_STRING`, `DRAW_CURVED_WINDOW` |
| Phone | `CREATE_MOBILE_PHONE`, `NEW_MOBILE_PHONE_CALL`, `ADD_LINE_TO_MOBILE_PHONE_CALL` |
| Money | `ADD_SCORE`, `STORE_SCORE`, `IS_SCORE_GREATER` |
| Police | `ALTER_WANTED_LEVEL`, `CLEAR_WANTED_LEVEL`, `DONT_DISPATCH_COPS_FOR_PLAYER` |
| Saves | `ACTIVATE_SAVE_MENU`, `DO_AUTO_SAVE`, `REGISTER_SAVE_HOUSE` |
| Cutscenes / interiors | `INIT_CUTSCENE`, `START_CUTSCENE`, `HAS_CUTSCENE_FINISHED`, `ACTIVATE_INTERIOR`, `GET_INTERIOR_AT_COORDS` |
| Property icons | `CREATE_FORSALE_PROPERTY_PICKUP`, `CREATE_PROTECTION_PICKUP` |
| Traffic density | `SET_CAR_DENSITY_MULTIPLIER`, `SET_PED_DENSITY_MULTIPLIER` |

- [V] IV-SDK .NET adds phone-number registration for scripts, native interception and ScriptHookDotNet-style notifications — [releases](https://github.com/ClonkAndre/IV-SDK-DotNet/releases)
- [V] A second native reference, with C++ declarations and community notes, is maintained by HappinessMP (last commit 3 Dec 2026). Many entries still have an empty description, e.g. `TASK_COMBAT`, `SET_GROUP_MEMBER` — [HappinessMP/natives](https://github.com/HappinessMP/natives)

**Memory and pools**
- [V] FusionFix's source states GTA IV is a 32-bit process and "what runs out first is its address space, not video memory"; heavy areas or big texture mods can consume it until an allocation fails. The game's own streaming budget dates from 2008: 800 MB at high texture quality — [memory.ixx](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/master/source/memory.ixx)
- [V] Current FusionFix (readme, may include unreleased work) frees about 500 MB for streaming and adapts the budget to free address space — [readme](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix)
- [V] FusionFix v5.1.0 (30 Sep 2026) added an .ini option showing streaming memory, virtual heap and process memory next to the FPS counter: handy for debugging your own scripts — [releases](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)
- [V] FusionFix's developers comment: "Increasing all pools is not safe, leads to crashing", and a full vehicle-structure pool crashes the game — [limits.ixx](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/master/source/limits.ixx)
- [S/F] Reported default pools: about 120 full peds, 150 distant "dummy" peds, 140 vehicles. One author raised vehicles to 200 and crashed after about three minutes — [popctl](https://www.nexusmods.com/gta4/mods/1398), [IV Tweaker thread](https://gtaforums.com/topic/979531-iv-tweaker-modloader-limit-adjuster-for-gta-iv/)

**Crashes and saves**
- [V] When the game crashes after loading, the guide says the cause usually "has something to do with script mods", and recommends disabling them one by one — [troubleshooting.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/troubleshooting.md)
- [V] SCO Studio's guide warns that changing the wrong script `GLOBAL` "can break a save" — [language.md](https://github.com/xexpoiiison/SCO-Studio/blob/main/docs/language.md)
- [V] CLEO scripts restart when a save loads; IV-SDK .NET raises a `GameLoad` event — [script-lifecycle.md](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/script-lifecycle.md), [Scripts.h](https://github.com/ClonkAndre/IV-SDK-DotNet/blob/main/IVSDKDotNetWrapper/Scripts.h)

### Inferences
- **Realistic beginner projects**: bodyguards, gang wars, survival waves, taxi/delivery/bounty jobs, races, police-chase challenges, protection-racket territories, vehicle spawner, personal garage. All combine the natives above with existing assets.
- **Harder**: new phone menus, persistent property empires, reusing cutscenes outside their mission context, new voiced dialogue, brand-new interiors.
- **Persistence**: treat property owned, gang level etc. as your own INI/JSON file, written alongside the save. Framework variables are lost on reload unless you store them. Money given with `ADD_SCORE` should persist with the normal save (inference).
- **Safe budget**: the player, traffic and your script share the same pools. Start with 8-12 scripted peds and 3-4 vehicles, delete or release them (`MARK_..._AS_NO_LONGER_NEEDED`), always wait for models to load, and check entities still exist. These numbers are a conservative judgement, not documented limits.
- Episode assets (e.g. TBoGT/TLAD vehicles, weapons, interiors) should not be assumed available in the base game; test each one or run the script inside that episode.

### Gaps
- Exact pool sizes and the maximum bodyguards per group are not officially documented; read the latter in game with `FIND_MAX_NUMBER_OF_GROUP_MEMBERS`.
- No authoritative source found on how custom script data interacts with GTA IV saves.

## 4. Asset tools: OpenIV, data files, textures, map

### Takeaway
OpenIV 4.1 (2022) is still the standard archive editor and supports CE. With FusionFix's `update` folder you can test changed files without overwriting originals.

### Cited Findings
- [S] OpenIV 4.1 was announced 18 Jan 2022, updated for GTA IV Complete Edition, including TLAD/TBoGT animations and cutscenes — [openiv.com](https://openiv.com/), [GTAMods wiki](https://gtamods.com/wiki/OpenIV). No newer version was reliably confirmed; "4.1.1" and "2026" claims come from third-party download sites and are not trustworthy.
- [V] Gillian's guide (Dec 2026) still recommends openiv.com, with a PCGamingWiki mirror of 4.1 if the site is down — [openiv.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/openiv.md)
- [V] It creates, extracts and edits `.img`/`.rpf` archives — [openiv.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/openiv.md)
- [S] It has a WTD texture editor (create, replace, delete images), text-based WPL (map placement) editing, and openFormats for moving models to 3ds Max with GIMS IV — [GTAMods wiki](https://gtamods.com/wiki/OpenIV), [GTAForums tutorial](https://gtaforums.com/topic/471583-importing-a-custom-iv-map-object/)
- [V] "Fusion Overloader": recreate the original path under `update`, e.g. `update/common/data/WeaponInfo.xml` or `update/TLAD/common/data/WeaponInfo.xml`; originals stay untouched. Works on CE and 1.0.8.0/1.0.7.0 with current FusionFix — [modloading.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/modloading.md)
- [V] Keep a single `.img` under 1.5 GB; too many `.img` mods can exceed a limit, visible as missing traffic in TBoGT — [modloading.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/modloading.md), [companion-mods.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/companion-mods.md)
- [S/F] `handling.dat` (vehicle physics) is a text file in `common/data`, editable with Notepad++ — [LCPDFR tutorial](https://www.lcpdfr.com/tutorials/index.action/grand-theft-auto-iv/vehicle-modification-tutorial/how-to-edit-gta4-handling-lines-r99/)

### Inferences
- Difficulty: `handling.dat`/`WeaponInfo.xml` = easiest first mod (no code); WTD recolour = easy; adding `peds.ide`/`vehicles.ide` entries = medium; WPL map edits = medium/hard; new collision/models = hard and outside "existing assets only".
- Map edits made only of existing props can often be replaced by spawning objects from a script, which is easier to undo.

### Gaps
- No current page was opened specifically for `peds.ide`; the map tutorials found are many years old.

## 5. Multiplayer: what exists today?

### Takeaway
There is **no official multiplayer in the version sold today**: Rockstar removed it in 2020. One nuance: the old GFWL multiplayer reportedly still functions on downgraded 1.0.7.0/1.0.8.0 copies. For two friends writing scripts, HappinessMP (CE, Lua/JavaScript, own server) is the liveliest platform; for playing the story together there is a new early-alpha co-op mod.

### Cited Findings
- [S] Rockstar's notice lists GFWL, multiplayer mode and leaderboards as no longer available in Complete Edition — [Rockstar Support](https://support.rockstargames.com/articles/5znA3ag8pAsKuExHi2I3aa/grand-theft-auto-iv-and-grand-theft-auto-episodes-from-liberty-city-updates-to-remove-games-for-windows-live); Steam return 19 March (2020) without multiplayer — [PC Gamer](https://www.pcgamer.com/gta-4-returns-to-steam-on-march-19-without-multiplayer)
- [V, community claim] The guide says official multiplayer "is not shut down" but works only on downgraded builds with GFWL set up, a valid GFWL key, no Linux, and possible port forwarding — [multiplayer.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/multiplayer.md)

| Platform | Alive? | Game version | Scripting | Own server | FusionFix |
|---|---|---|---|---|---|
| HappinessMP | Yes: Update 3.2, 23 Nov 2026 [S] | CE | Lua 5.5, JavaScript [S] | Yes | Only its own special build |
| GTA Connected | Available, IV work in recent changelogs, dates unknown [S] | 1.0.7.0 / 1.0.8.0 | JavaScript [S] | Yes | Not loaded |
| Liberty City Together (story co-op) | Yes: 0.3.0-alpha, Dec 2026 [S] | CE 1.2.0.59 | Not a scripting platform | Two players, Steam or LAN/VPN | 5.1.2 required |
| CoopIV (Nexus 1988) | Yes: 0.20.3 [S] | 1.0.8.0 + IV-SDK .NET 1.9.1 | n/a | Local, one screen, two controllers | n/a |
| IV:MP / IV-Network | Legacy | old builds | Lua/other | historical | n/a |

- [V] HappinessMP is "only compatible with the Complete Edition and does not support any custom mods"; you can host your own servers with your own scripts; it needs Social Club and lacks Rockstar's official modes — [multiplayer.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/multiplayer.md)
- [S] HappinessMP 3.0 (7 Oct 2026) requires server 2.4; server download last updated the same day — [blog](https://happinessmp.net/blog/), [server docs](https://happinessmp.net/docs/server/getting-started/)
- [V] Its natives repository was updated 3 Dec 2026 and documents calls for Lua and JavaScript — [HappinessMP/natives](https://github.com/HappinessMP/natives)
- [S] Resources pick one language in a meta file and declare client/server/shared scripts — [resource docs](https://happinessmp.net/docs/scripting/resource/)
- [V] GTA Connected loads only ZolikaPatch and ZMenuIV among mods — [multiplayer.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/multiplayer.md)
- [S] GTA Connected needs retail 1.0.7.0/1.0.8.0 — [wiki](https://wiki.gtaconnected.com/GamesAndVersions); its server uses the SpiderMonkey JavaScript engine — [server history](https://gtaconnected.com/versions/server/)
- [S] Argonath RPG says the IV:MP Liberty City community now runs on HappinessMP — [Argonath](https://argonathrpg.eu/liberty-city/)
- [S] Liberty City Together: only early missions tested, episodes untested, crashes expected; both players need matching versions — [Nexus 1794](https://www.nexusmods.com/gta4/mods/1794)
- [V] FusionFix itself says multiplayer is not supported — [readme](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix)

### Inferences
- Single-player scripts do not carry over automatically to HappinessMP: entities must be synchronised and split into client/server code. But the native names are the same, so knowledge transfers, especially from JavaScript (CLEO Redux) to HappinessMP JavaScript.
- Sensible path: learn in single player first, then port the best idea to a private HappinessMP server.
- Keep a separate clean game copy for multiplayer.

### Gaps
- Live player counts, HappinessMP server operating systems, and GTA Connected release dates were not verifiable.
- XLiveLessNess (GFWL replacement) is described as working only partly — [multiplayer.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/extras/multiplayer.md).

## 6. Rockstar / Take-Two policy

### Takeaway
Private, free, single-player mods are generally tolerated, not licensed. Multiplayer, imported third-party or cross-game content, selling mods, and "new games, stories, missions, or maps" fall outside that tolerance. Rockstar published additional guidelines in September 2026.

### Cited Findings
- [V as quoted by FusionFix; original page blocked] "Take-Two has agreed that it generally will not take legal action against third-party projects involving Rockstar's PC games that are single-player, non-commercial, and respect the intellectual property (IP) rights of third parties. This does not apply to (i) multiplayer or online services; (ii) tools ... that could be used to impact multiplayer or online services, or (iii) use or importation of other IP (including other Rockstar IP) in the project; or (iv) making new games, stories, missions, or maps." — [quoted in FusionFix readme](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix), original: [Rockstar Support](https://support.rockstargames.com/articles/5NVOAYjcTomO8v6SX2k76k/pc-single-player-mods)
- [S] Take-Two calls it neither licence nor endorsement and can withdraw it at any time — [GTA Intel](https://gtaintel.com/news/rockstar-mod-guidelines-explained-gta-6), [RockstarINTEL](https://rockstarintel.com/rockstar-issues-policy-update-on-roleplay-servers-gta-rp-fivem-and-more/)
- [S] New Mod Guidelines reported as published 10 Sep 2026: no expansion of official storylines, no mixing assets from different Rockstar titles, no reused voice acting, no third-party brands, no implied endorsement; monetisation only through approved channels; gambling mechanics barred — [The FPS Review](https://www.thefpsreview.com/2026/09/22/rockstar-lays-down-the-law-on-modders-with-a-new-set-of-rules-and-restrictions-for-grand-theft-auto-red-dead-redemption-and-its-other-games/), [Beebom](https://beebom.com/gta-6-modding-restrictions-could-get-strict-under-rockstars-new-mod-rules/), [1vX](https://1vx.gg/news/rockstar-s-mod-rules-bar-story-expansions-and-unofficial-ports-ahead-of-gta-6). Secondary coverage; outlets differ on details, including enforcement.
- [S] Take-Two has forced closures of unofficial GTA V multiplayer platforms (RAGE:MP, alt:V) — [PC Gamer, RAGE:MP](https://pcgamer.com/games/grand-theft-auto/take-two-forces-shutdown-of-grand-theft-auto-multiplayer-modding-platform-rage-mp), [PC Gamer](https://www.pcgamer.com/games/grand-theft-auto/rockstar-celebrates-official-gta-mod-support-by-nuking-non-official-mod-platform)

### Inferences
- Using only GTA IV + its own episodes' assets, free and offline, is the lowest-risk design. Free-roam systems and activities are safer to publish than "new story missions".
- No evidence was found of action against HappinessMP or GTA Connected, but the policy does not protect them, so they could disappear.
- Personal experiments on one's own PC and public distribution are different situations; read the official text before publishing. This is not legal advice.

### Gaps
- Rockstar's own pages could not be opened, so exact current wording of the September 2026 guidelines is unverified.
- Whether episode assets used in the base game count as "other Rockstar IP" is not stated in any source read.

## 7. Suggested toolchain and first steps

### Takeaway
Own copy of CE 1.2.0.59 + FusionFix 5.1.2 + CLEO Redux 1.6.0 + VS Code, with OpenIV 4.1 for data files and SCO Studio as a read-only "how did Rockstar do it?" reference.

### Cited Findings
- Components and versions are sourced in sections 1 and 4: [FusionFix](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases), [CLEO Redux](https://github.com/cleolibrary/CLEO-Redux), [OpenIV guide](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/openiv.md), [SCO Studio](https://github.com/xexpoiiison/SCO-Studio)

### Inferences
1. Copy the game folder and back up saves (`Documents\Rockstar Games\GTA IV\Profiles` on CE per the [universal-modder note](https://github.com/rehan-remade/universal-modder/blob/main/knowledge/games/grand-theft-auto-iv/complete-edition-after-a-steam-re-update-1-0-8-0-mod-stack-s.md)).
2. Install FusionFix; check the game is stable first.
3. Add CLEO Redux; run a text-on-screen script. If it conflicts, try Tomasak's SHDN fork.
4. Spawn one car, then one bodyguard with a blip, then one enemy group; only then build a game loop.
5. Add INI persistence and clean-up code before increasing numbers.
6. Reconsider IV-SDK .NET when an official CE version appears or the unofficial port matures.

### Gaps
- The whole stack is a reasoned recommendation, not a tested configuration.

## Sources that could not be opened (network-blocked)
pcgamingwiki.com, gillian-guide.github.io (its GitHub source was read instead), support.rockstargames.com, happinessmp.net, gtamods.com, steamcommunity.com, libertycity.net, gtaintel.com, re.cleo.li (GitHub docs read instead), library.sannybuilder.com (JSON read instead). Nexus Mods, GTAForums, gtaconnected.com, openiv.com and the press articles were not opened; they are cited from search extracts only.
