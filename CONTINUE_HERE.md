# Continue here

## Dragonhaven Reborn • 12 December 2026

Current gameplay commit **f1e1cf1** on public **dev/codex-assets**, verified against GitHub. Owner-only source lineage **6d4b3ae** on dev/owner-production. Fetch before editing. Older notes below are historical. The public branch has separate ancestry to protect restricted reference boards. Never push private history. See [collaboration](COLLABORATION.md), [current production notes](knowledge/Production_Pipeline/Dragonhaven.md) and [latest brief](MASTER_DIRECTIVE.md).

Open FEED_IT.rbxlx. Dragon art remains deferred. The first priority is to rerun StudioGameplayChecks with an active rendered client, press E and verify LastEat before starting the temporary Script. Review tests/dragonhaven-studio.json. Then check compact menus, the arena and multiplayer world rewards. The new Bramble GLB is offline only. Visual and release gates remain open.

1. Open `HANDOFF.md`, `MASTER_DIRECTIVE.md`, `AGENTS.md`, and `CURRENT_STATE.md`. Read the full latest brief at `references/user_briefs/legendary-evolution-definitive-full-production-directive.txt`.
2. Pull the latest private repository changes before editing. Confirm `git status` and the commit recorded in `CURRENT_STATE.md`. Do not overwrite another developer's uncommitted place.
3. Open `FEED_IT.rbxlx` in Roblox Studio and enable Studio MCP. Discover its current Studio ID. Run `python tools/verify_project.py` to check all nine mapped Luau sources against the saved place.
4. Re-run isolated Studio Play suites in `tests/` after any game change. The most recent local map suite passed 6/6 after the village source was synchronized; gameplay 19/19, combat 6/6, and boss 9/9 are from the earlier checkpoint and need rerunning after further changes.
5. Inspect the actual spawn and elevated Play views. Current visual gate FAIL: architecture, circular coast, sparse regions, creature animation and landmark quality remain below the brief.
6. Highest-priority next task: refine the draft `assets/blender/EternalGuardian/` model, then resolve Roblox asset upload permission and import it into the saved place. The neck defect was fixed, but the face/surface treatment still needs substantial art work. It has **not** been imported. Do not present its Blender preview as gameplay.
7. Continue with Dragonhaven art, feeding/creature animation, articulated Bramble Golem, the 900-second boss scheduler and Join Battle. Keep unfinished Longwei, monetization, multiplayer and mobile gates explicit.

Do not publish or spend money. Update `CURRENT_STATE.md`, `TEST_REPORT.md`, `TASKS.md`, and `BUG_TRACKER.md` before each verified commit.

## Active production redirection

Dragon/Longwei art: DEFERRED — REQUIRES FUTURE ARTISTIC RECONSTRUCTION. Do not resume dragon anatomy, topology, textures, rigging or renders without explicit authorization. Preserve all revisions. Current priority is the correct FEED IT Studio connection, Bramble Golem model/rig/animations/encounter, feeding and starter creatures, then 900-second boss scheduling and Dragonhaven/UI. Binding brief: `references/user_briefs/production-redirection.txt`.

## 2026-12-12 active game-production checkpoint

Dragon and Longwei art is DEFERRED — REQUIRES FUTURE ARTISTIC RECONSTRUCTION. No dragon files were edited in this pass. Connected the correct local FEED_IT.rbxlx after the owner opened it; confirmed GameService, BossEncounter, Shared, VillageGenerator and EnemyAssets.BrambleGolem. Rollback: backups/FEED_IT_before_bramble_redirect_2026-12-12.rbxlx.

Implemented in BossEncounter: independent generated head articulation; timed two-arm anticipation, downstroke and recovery; final phase at 20% health; Ancient Rupture attack with 15-stud warning radius, 2.1-second telegraph and server-controlled 28 damage; impact timestamp. This is interim articulation of the existing generated segments, not the requested full custom rig or complete 15-clip library.

Fresh actual Studio Play: existing boss regression 9 PASS / 0 FAIL; new phase-three/motion/timing suite 5 PASS / 0 FAIL. Result: tests/boss-redirection-results.json. Actual screenshot: evidence/bramble-redirection-play.png (general running arena encounter, not a frame proof of the third-phase strike). Play stopped, no temporary QA Scripts left in Edit, local place saved. Local parity check: 9/9 mapped sources match. Rojo/Selene/StyLua unavailable. No new multiplayer, mobile, live persistence or device-performance claims.

Visual gate remains FAIL: golem requires a proper articulated custom model/rig and animation library; arena signage, architecture, UI theme and environmental composition remain below the reference. Scheduler still uses the old encounter/reset flow; the requested 900-second event system is NOT IMPLEMENTED. Next: build the non-dragon Bramble rig/animation pipeline with the existing concept, then connect animation events to damage and implement scheduled encounters without breaking feeding/rewards. Continue from the correctly connected local place; rediscover Studio ID each session.
