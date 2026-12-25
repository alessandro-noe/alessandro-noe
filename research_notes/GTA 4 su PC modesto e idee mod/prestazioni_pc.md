# GTA IV performance on an Asus laptop with GeForce 820M, Core i3, 4 GB DDR3 (FusionFix / DXVK)

Research date: 25 Dec 2026. Evidence labels: **[MEASURED]** a figure from a described test; **[ANECDOTE]** a user report, uncontrolled; **[DOC]** project or vendor documentation; **[ESTIMATE]** calculator or guide estimate, not a test; **[EXTRAPOLATION]** my own reasoning (in Inferences only).

Access marks: **(read)** = page or repository file opened directly; **(search)** = seen only through a search-tool summary, page itself not opened. PCGamingWiki and Notebookcheck were blocked by the network proxy; Steam, GTAForums, Tom's Hardware, NVIDIA, Intel, Rockstar and Quora pages were only seen via search summaries.

## Does the 820M support Vulkan, and is DXVK usable on it?

### Takeaway
No. The 820M is a Fermi GPU (GF117). DXVK cannot run on it in any version, and the main GTA IV modding guide names the 820M explicitly as unsupported. Use DirectX 9. The Intel iGPU changes this only if the i3 is 6th generation (Skylake) or newer, and then the game would be rendering on the Intel GPU, not the 820M.

### Cited Findings
- [DOC] The guide's requirements for the "Latest" DXVK say: "GeForce 810M, GeForce 820M, GeForce 825M, GTX 870M, GTX 880M, GeForce 910M and GeForce 920M are not supported." (read) — [Gillian's GTA IV Modding Guide, optimization.md](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/optimization.md)
- [DOC] The "Legacy" DXVK route (DXVK-Sarek / dxvk-async 1.10.3) needs NVIDIA Kepler (GeForce 600) or newer, or Intel Skylake (6th gen) or newer; "If you don't fall under the list, you can not use DXVK." List applies to Windows only (read; typo in original corrected) — [same guide](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/optimization.md)
- [DOC] DXVK 3.x requires Vulkan 1.4; even legacy DXVK 1.10.3 requires a Vulkan 1.1 driver (read) — [DXVK wiki, Driver support](https://github.com/doitsujin/dxvk/wiki/Driver-support)
- [DOC] NVIDIA's 391.35 release notes list Vulkan 1.0 for Kepler, Maxwell, Pascal and Volta; Fermi is not named (search) — [NVIDIA 391.35 release notes PDF](https://us.download.nvidia.com/Windows/391.35/391.35-win10-win8-win7-desktop-release-notes.pdf)
- [DOC] NVIDIA staff reply, March 2016: Fermi is not supported by the Vulkan driver "at this time" (search) — [NVIDIA Developer Forums, 364.12 thread](https://devtalk.nvidia.com/default/topic/925605/nvidia-364-12-release-vulkan-glvnd-drm-kms-and-eglstreams?offset=30)
- Conflict: users in the "Fermi support?" thread mention partial or later Fermi Vulkan support, while another user there reports no Vulkan app working. Unconfirmed, and it would not meet DXVK's Vulkan 1.1 minimum if it was Vulkan 1.0 (search) — [NVIDIA Developer Forums](https://forums.developer.nvidia.com/t/fermi-support/41412)
- [DOC] Game Ready drivers stopped for Fermi in April 2018; critical security updates ran only to January 2019 (search) — [NVIDIA support plan for Fermi](https://nvidia.custhelp.com/app/answers/detail/a_id/4654/~/support-plan-for-fermi-series-geforce-gpus)
- [ANECDOTE] Users report 391.35 as the last working driver for the 820M (search) — [GeForce Forums](https://www.nvidia.com/en-us/geforce/forums/game-ready-drivers/13/287888/cant-install-820m-drivers-help/)
- Intel on Windows: Vulkan starts at Skylake; Haswell (4th gen) was never included on Windows according to Intel Community threads (search) — [PC Gamer](https://www.pcgamer.com/intel-launches-full-support-for-vulkan-api/), [Intel Community](https://community.intel.com/t5/Graphics/Vulkan-support-for-HD4600-on-windows/m-p/398472/highlight/true)
- On Linux only, Mesa's HASVK covers Ivy Bridge/Haswell/Broadwell iGPUs, with incomplete Haswell support (search) — [Phoronix](https://www.phoronix.com/news/Intel-ANV-HASVK-Split-Merged)
- [DOC] If a Vulkan start fails, the development README says FusionFix falls back to DirectX 9. This sentence is in the master README, not in the v5.1.2 one, so do not rely on it in the current release (read) — [FusionFix README, master](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix)

### Inferences
- [EXTRAPOLATION] On an i3 of generation 2 to 5, neither GPU can run DXVK on Windows. This is the likely case, since 820M Asus models reviewed used Haswell chips.
- [EXTRAPOLATION] With a 6th-gen i3, DXVK would see only the Intel GPU as a Vulkan device. Worth a trial only if DX9 on the 820M is unsatisfactory; no test of that swap was found.
- The commonly repeated advice "install DXVK / set Graphics API to Vulkan" does not apply to this laptop. In FusionFix, leave Graphics API on DirectX 9.

### Gaps
- No NVIDIA page was opened that states "820M: no Vulkan" by model. The conclusion rests on the guide's explicit model list plus NVIDIA's architecture list.
- Quick check on the machine: run GPU-Z (chip name, VRAM, Vulkan box) or `vulkaninfo`.

## What exactly is the 820M, and how close are its relatives?

### Takeaway
An entry-level 2014 mobile chip: GF117 Fermi, 96 shaders, 64-bit DDR3. The GT 720M and 710M are nearly the same part, so reports on those are fair stand-ins.

### Cited Findings
- [DOC] GF117 (Fermi, 28 nm), announced January 2014, 96 shaders, 16 TMUs, 4 ROPs, about 0.78 GHz, 64-bit bus, 1800 MHz DDR3 (search) — [Notebookcheck 820M](https://www.notebookcheck.net/NVIDIA-GeForce-820M.108477.0.html)
- [DOC] "Almost identical to the old GeForce 710M and GT 720M"; 3D performance similar to GT 720M and Iris 5100 (search) — [Notebookcheck 820M](https://www.notebookcheck.net/NVIDIA-GeForce-820M.108477.0.html)
- [DOC] GT 720M is somewhat above GT 620M and clearly below GT 630M in most cases (search) — [Notebookcheck GT 720M](https://www.notebookcheck.net/NVIDIA-GeForce-GT-720M.90247.0.html)
- Asus X555/K555 family shipped with Haswell i3/i5/i7, 4 to 8 GB RAM and 820M or 840M; one reviewed i3 unit had an i3-4030U and a 1 TB hard drive (search) — [TLBHD](https://www.tlbhd.com/asus-x555-k555-review-19364/), [Notebook Italia](https://notebookitalia.it/asus-x555-k555-recensione-20543)
- [MEASURED] In a stress test of an X555, the GPU reached 86 °C without throttling while the CPU fell to its base clock (search) — [LaptopMedia](https://laptopmedia.com/review/asus-k555-x555-review-good-looks-and-decent-specs-equals-excellent-daily-driver/)
- [ANECDOTE] One user's GT 820M seemed to underclock in games; suggested fixes were a driver reinstall, "prefer maximum performance", and checking heat (search) — [Tom's Hardware](https://forums.tomshardware.com/threads/help-looks-like-my-gt-820m-is-underpowered.2646627/)

### Inferences
- [EXTRAPOLATION] The friend's laptop may be from the X550/X555/K555 family, but this is a guess from the parts list, not a fact.
- The 64-bit memory bus makes the GPU sensitive to resolution, reflections and shadow maps.

### Gaps
- No source confirmed the split between 1 GB and 2 GB models. Must be read off the machine.
- Beware: "Radeon 820M" is a recent, unrelated AMD iGPU. Search results mix them; ignore its fps figures.

## Official requirements

### Takeaway
On paper the laptop meets the RAM and VRAM minimums. The CPU is the uncertain item, because Rockstar's own page asks for a quad core.

### Cited Findings
- [DOC] Rockstar support page: Windows 10 64-bit; Core 2 Quad Q6600 2.4 GHz or Phenom 9850; 2 GB RAM; 512 MB GeForce 8600 or Radeon 3870; 22 GB disk (search) — [Rockstar Support](https://support.rockstargames.com/articles/7BOteXZsOSvgaEsyzz743i/grand-theft-auto-iv-pc-system-requirements)
- [DOC] Steam Complete Edition minimum: Windows 10 64-bit; Core 2 Duo 1.8 GHz or Athlon X2 2.4 GHz; 1.5 GB RAM; 256 MB GeForce 7900 or Radeon X1900; 22 GB disk (search) — [Steam](https://store.steampowered.com/app/12210/Grand_Theft_Auto_IV_The_Complete_Edition/)
- Conflict: Rockstar's and Steam's figures differ. Third-party sites describe the Rockstar figures as the "recommended" tier (search) — [canirungta](https://canirungta.com/gta-4)
- [DOC] The Rockstar Games Launcher dropped Windows 7, 8 and 8.1 on 30 January 2024 (search) — [GameRant](https://gamerant.com/rockstar-games-launcher-windows-78-support-end-update-1084-patch-notes/), [RockstarINTEL](https://rockstarintel.com/rockstar-games-to-end-support-for-windows-7-windows-8/)

### Inferences
- The Steam/Rockstar gap probably reflects minimum versus recommended from the 2008 release, but no official page confirming this was opened.

### Gaps
- Original 2008 minimum/recommended box text not verified from a primary source.

## Performance reports on this or similar hardware

### Takeaway
No controlled GTA IV benchmark was found for the 820M or its close equivalents with an i3 and 4 GB. The nearest evidence brackets the machine: weak Intel iGPU systems at roughly 10 to 30 fps, and a clearly stronger laptop holding a 36 fps cap at 1366x768.

### Cited Findings
- [ANECDOTE] Exact GPU: 820M, about 1.7 GHz CPU, 4 GB RAM. The game defaulted to 800x600/low; replies blamed the CPU, the GPU and poor optimization. No fps given (search) — [Tom's Hardware](https://forums.tomshardware.com/threads/why-is-gta-4-running-on-low-settings-on-my-nvidia-geforce-820m.2272473/)
- [ANECDOTE] GT 550M + i5-2410M (stronger GPU): "pretty decent performance" on medium; the reply was to a GT 720M owner. No fps (search) — [GTAForums](https://gtaforums.com/topic/563248-best-settings-for-gta-iv-in-laptop/)
- [ANECDOTE] HD 4000: 15 to 30 fps, average 22 (search) — [Steam discussion](https://steamcommunity.com/app/12210/discussions/0/558754259377708944/?l=english)
- [ANECDOTE] i3-3110M with HD 4000: about 10 fps at 720p (search; the search summary did not make clear which of its listed threads this came from, treat as weak) — [likely Steam discussion](https://steamcommunity.com/app/12210/discussions/0/558750717612962648/)
- [ESTIMATE] Low-end guide: 30 to 40 fps on older Intel HD Graphics at 1280x720, "depending on CPU and RAM" (search) — [Steam guide](https://steamcommunity.com/sharedfiles/filedetails/?id=3640437896)
- [ANECDOTE] Stronger laptop: i5-8250U, Radeon 530 2 GB, 8 GB DDR4: steady 36 fps with a 36 fps cap, 1366x768. Settings: textures medium, reflections medium, water high, shadows medium, night shadows off, view distance 22, detail distance 24, vehicle density 15, VSync off. The user credits thermal tuning (read) — [FusionFix issue #1486, 26 Sep 2026](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/1486)
- [ESTIMATE] An fps calculator gives i3-4030U + 820M about 31 fps on ultra to 82 on low at 1080p, while another page of the same site gives about 9 fps with a different i3. Contradictory, not measurements: do not use (search) — [pc-builds](https://pc-builds.com/fps-calculator/result/0AJ0IV045/core-i3-4030u/geforce-820m/grand-theft-auto-iv/)
- CPU: a second-hand account of a HardOCP test says a tri-core was clearly slower than all quads tested (search) — [AnandTech forums](https://forums.anandtech.com/threads/amd-competition-for-core-i3-gamers-thread.2024223/post-28994597)

### Inferences
- [EXTRAPOLATION, low confidence] A 30 fps cap at 1280x720 or 1366x768 is a sensible *target*, not a forecast. Expect it to hold in interiors and quiet areas, with drops into the 20s, possibly lower, when driving fast through Algonquin, in rain, at night, or in shootouts. Steady 60 fps is not realistic.
- [EXTRAPOLATION] In city driving the CPU is likely to be the first limit; lowering resolution alone will then help little.
- How the unknowns change the answer (all [EXTRAPOLATION]):

| Unknown | Worse case | Better case |
|---|---|---|
| CPU | Low-voltage "U" i3 (about 1.7 to 2.0 GHz, no turbo): more and deeper city drops; density and distances must be low | Full-voltage "M" i3 (about 2.4 GHz+): a 30 cap is more attainable |
| CPU generation | 2nd to 5th gen: no DXVK at all | 6th gen+: DXVK possible on the Intel iGPU only |
| VRAM | 1 GB: medium textures, low distances | 2 GB: high textures may fit, but do not raise shadows/reflections, the chip is no faster |
| Windows | 7/8/8.1: current Launcher unsupported, so the Complete Edition is a problem | 10 64-bit: supported path. 11: such CPUs are not on Microsoft's list and the OS is heavier on 4 GB |
| Disk | HDD: longer loads, pop-in and stutter when driving | SATA SSD: smoother streaming, same average fps |
| RAM layout | One 4 GB stick: single channel | 2x4 GB = 8 GB dual channel: the most useful upgrade with an SSD, if the laptop has a free slot |

### Gaps
- No YouTube result with a stated GTA IV fps on GeForce 820M/720M/710M/920M was found. Reddit gave nothing usable.
- No 1% low or frametime data for any similar machine.

## What FusionFix currently does

### Takeaway
Latest release found is v5.1.2 (October 2026). It fixes many graphics and script bugs and adds an fps limiter, but it is not a free speed boost: several features cost GPU time and must be turned off here. The GitHub README describes unreleased features, so do not promise them.

### Cited Findings
- [DOC] v5.1.2 tag dated 8 Oct 2026 (releases page shows 15 Oct); v5.1.1 1 Oct 2026; v5.1.0 30 Sep 2026; v5.0.0 3 May 2026; v4.0.5 26 Oct 2025 (read, repository tags) — [Releases](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)
- [DOC] Only the Complete Edition is fully supported. 1.0.7.0 and 1.0.8.0 need the separate Legacy Addon. Multiplayer is unsupported (read) — [README at v5.1.2](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/v5.1.2/readme.md)
- [DOC] v5.1.2 in-game options include FPS limiter, anti-aliasing, volumetric fog, sun shafts, shadow filter, extended sunlight, DOF, motion blur control, fps counter, and Graphics API: DirectX 9 or Vulkan through DXVK, restart required (read) — [README at v5.1.2](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/v5.1.2/readme.md)
- [DOC] v5.1.2 itself describes Extra Night Shadows as "extremely broken, not recommended" (read) — [README at v5.1.2](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/v5.1.2/readme.md)
- [DOC] v5.1.2 ini defaults: `ExtraDynamicShadows = 2`, `HighResolutionShadows = 0` ("very GPU intensive"), `FrameLimitType = 2` (sleep-yield, "uses less resources"), `LoadingFpsLimit = 30`, `MinigamesFpsLimit = 30` (read) — [FusionFix.ini at v5.1.2](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/v5.1.2/data/plugins/GTAIV.EFLC.FusionFix.ini)
- [DOC] v4.0.x fixed wrong VRAM detection, which "eliminates the need to use the availablevidmem launch argument, and commandline.txt in general"; SMAA became cheaper (read) — [Releases](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)
- **Unreleased as of 25 Dec 2026** (in the master README, absent from v5.1.2; 149 commits ahead): DirectX 12 option, shader precompilation, about 500 MB more streaming memory, no longer pinning the main thread to the first CPU core (fewer driving stutters), traffic/ped variety, headlight shadows rework (read, by comparing both versions) — [master README](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/master/readme.md)
- Performance cost:
  - [ANECDOTE] About 25% higher GPU usage versus v1.80 (2023). A collaborator said newer features are heavy "especially on low-end PCs" and advised disabling DOF and AA, lowering shadows, and disabling tree dynamic shadows (read) — [issue #235](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/235)
  - In the same thread one maintainer-side user said disabling all optional features gives vanilla-like performance; the reporter disputed it (read) — [issue #235](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/235)
  - [ANECDOTE] Extra Night Shadows cost 10 to 20 fps on a GTX 1650; closed as "not a bug" (read) — [issue #1617](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/1617)
  - [ANECDOTE] Several 2026 users with strong AMD GPUs reported heavy stutter with FusionFix; causes named were Steam shader pre-caching, the bundled DXVK 2.6.2 and AMD drivers (read) — [issue #1486](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/1486)

### Inferences
- FusionFix is still worth installing for fixes, VRAM detection and the limiter, with its extras off. Compare a run with and without it on this laptop, because the reports conflict.
- When the next release ships, the memory and CPU-pinning changes look directly relevant to a 4 GB i3 and deserve a retest.
- The old ini key `DynamicShadowForTrees` from 2023 advice is not in the v5.1.2 ini; `ExtraDynamicShadows = 0` is the closest current control (my reading).

### Gaps
- No FusionFix performance test on a Fermi or 1 to 2 GB GPU was found. Behaviour on driver 391.35 is unverified.

## Which settings cost most, and the recommended middle-ground setup

### Takeaway
Cut shadows, night shadows, distances and traffic first; keep textures at medium. Use DirectX 9, a 30 fps cap, no DXVK, and an empty commandline to begin with.

### Cited Findings
- [DOC] For poor performance, lower: shadow quality, night shadows, view/detail distance, shadow filter, depth of field, motion blur, reflection quality (read) — [Troubleshooting](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/troubleshooting.md)
- [DOC] Very High shadows cost too much for little gain; night shadows add 4 shadow maps per level; volumetric fog is performance-heavy; extended sunlight may be (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md)
- [DOC] The guide's Steam Deck profile, for much faster hardware, uses view distance 25, detail distance 31, density below 50 (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md)
- [ANECDOTE] One user found view and detail distance had the largest effect and resolution barely mattered (search) — [Tom's Hardware](https://forums.tomshardware.com/threads/low-fps-on-maximum-and-minimum-settings-gta4.2986493/)
- Conflict: another user reported 20 to 35 fps more going from 1080p to 720p (search) — [GTAForums](https://gtaforums.com/topic/960150-gta-4-full-resolution-lag/). Consistent with whichever part, CPU or GPU, is the limit.
- [DOC] Cap at 60 or 30 to avoid timing-related bugs (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md)
- commandline.txt:
  - [DOC] `-norestrictions` only unlocks graphics settings; `-nomemrestrict` disables memory restrictions; `-availablevidmem` sets available video memory (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md)
  - [ANECDOTE] Forcing both first options can cause "massive game instability", and overstating VRAM pushes data to slower system RAM (search) — [GTAForums FAQ](https://gtaforums.com/topic/458859-faq-how-to-use-commandline-switches/)
  - [DOC] `-availablevidmem` is unnecessary with FusionFix; never set it above the real VRAM (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md)
  - Conflict: the same guide recommends `-norestrictions -nomemrestrict -managed` for non-DXVK users, but its advice targets stronger recommended hardware, and FusionFix says commandline.txt is generally no longer needed (read) — [Additional setup](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/additional-setup.md), [Releases](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)
  - Texture mods and launch options are both suspects when the world disappears in long sessions (read) — [Troubleshooting](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/troubleshooting.md)
- Laptop:
  - [DOC] If the wrong GPU is used, add `GTAIV.exe` in NVIDIA Control Panel and set maximum performance (read) — [Troubleshooting](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/troubleshooting.md)
  - [ANECDOTE] On a laptop with a shared heatsink, plugged-in play, a frame cap, new thermal paste, a cooling stand and *lower* GPU power stopped CPU throttling (read) — [issue #1486](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/1486)

### Inferences
Proposed starting profile **[EXTRAPOLATION: my proposal, untested on this laptop]**

| Setting | Start here | If smooth | If it drops |
|---|---|---|---|
| Resolution | 1366x768 (if native) | keep | 1280x720 |
| Graphics API | DirectX 9 | keep | keep |
| Textures | Medium | High only with 2 GB VRAM | Medium |
| Reflections | Medium | Medium | Low |
| Water | Medium | Medium | Low |
| Shadows | Medium | High | Low |
| Night shadows / Extra Night Shadows | Off / Off | Low / Off | Off / Off |
| Shadow filter | Sharp | Soft | Sharp |
| Texture filter | Anisotropic x4 or nearest | x8 | Trilinear |
| View distance | 22 to 25 | 30 | 15 |
| Detail distance | 25 to 30 | 35 | 15 to 20 |
| Vehicle density | 20 to 25 | 35 | 10 to 15 |
| Anti-aliasing, fog, sun shafts, AO, extended sunlight, DOF, motion blur | Off | FXAA | Off |
| Fps limit | 30 (FusionFix) | 40 | 30 |
| VSync | Off | On if tearing bothers | Off |
| ini | `ExtraDynamicShadows = 0`, `HighResolutionShadows = 0` | 1 | 0 |
| commandline.txt | none | none | without FusionFix only: `-availablevidmem` at the real VRAM value |

- 4 GB RAM: close browser and overlays, leave the Windows page file on automatic, avoid HD texture and car packs, keep free disk space. If only one upgrade is possible: SSD for stutter, second RAM stick if other programs must stay open.
- Heat: play on mains, clean the fan, raise the rear. A cap reduces heat. Test both "maximum performance" and a cooler power plan, because the two sources above pull in opposite directions.
- Test method: same route by day and at night, 10 minutes each, FusionFix fps counter on, change one setting at a time.

### Gaps
- No source quantifies the cost of each setting on a similar GPU. PCGamingWiki's page could not be opened.

## Version conflict: performance versus script mods

### Takeaway
Stay on the Complete Edition 1.2.0.59 with FusionFix by default. Downgrade to 1.0.8.0 only when a chosen mod needs it. Performance is not a proven reason to downgrade.

### Cited Findings
- [DOC] Complete Edition: preferred for single player and FusionFix, includes EFLC, but needs the Rockstar Launcher and some old mods fail (read) — [Downgrading](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/downgrading/downgrading-the-game.md)
- [DOC] 1.0.8.0: best for mods made before 2020 and Liberty Tweaks, runs without the Launcher once DRM is removed, limited FusionFix compatibility, EFLC only through mods (read) — [Downgrading](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/downgrading/downgrading-the-game.md)
- [DOC] 1.0.4.0: "Slightly better average FPS" but "Awful framepacing", little or no mod support. Not recommended (read) — [Downgrading](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/downgrading/downgrading-the-game.md)
- [DOC] ScriptHookDotNet works on all versions, with a different build for 1.2.0.59 (Tomasak) and for 1.0.8.0 and older (ClonkAndre 1.7.2.0 plus ScriptHook) (read) — [Mod dependencies](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/mod-dependencies.md)
- [DOC] IV-SDK .NET works only on 1.0.7.0 and 1.0.8.0 (read) — [Mod dependencies](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/mod-dependencies.md)
- [ANECDOTE] On 1.0.7.0 one user found ScriptHookDotNet worked with ASI loader up to 7.2.0 but FusionFix needed a newer loader that crashed (search, may be outdated) — [GTAForums](https://gtaforums.com/topic/993910-gta-iv-simplified-downgrading-guide-how-to-use-fusionfix-on-older-patches/)

### Inferences
- New scripts for this laptop are best written for ScriptHookDotNet on 1.2.0.59, or prepared for 1.0.8.0 if IV-SDK .NET features are needed. Choose before starting, because saves need converting on downgrade.
- If downgrading, prefer 1.0.8.0 over 1.0.7.0: the current guide centres on 1.0.8.0.
- Script mods that spawn many cars or peds load the i3 first; keep spawn counts small.
- If the laptop runs Windows 7 or 8, 1.0.8.0 avoids the current Launcher requirement, but a legitimate copy still has to be obtained and downgraded.

### Gaps
- No benchmark comparing 1.2.0.59, 1.0.8.0 and 1.0.7.0 was found.
