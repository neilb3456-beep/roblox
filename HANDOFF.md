# Portable development handoff

## Dragonhaven Reborn • 12 December 2026

Current gameplay commit **f1e1cf1** on public **dev/codex-assets**, verified against GitHub. Owner-only source lineage **6d4b3ae** on dev/owner-production. Fetch before editing. Older notes below are historical. The public branch has separate ancestry to protect restricted reference boards. Never push private history. See [collaboration](COLLABORATION.md), [current production notes](knowledge/Production_Pipeline/Dragonhaven.md) and [latest brief](MASTER_DIRECTIVE.md).

Open FEED_IT.rbxlx. Dragon art remains deferred. The first priority is to rerun StudioGameplayChecks with an active rendered client, press E and verify LastEat before starting the temporary Script. Review tests/dragonhaven-studio.json. Then check compact menus, the arena and multiplayer world rewards. The new Bramble GLB is offline only. Visual and release gates remain open.

## Start on another computer

1. Obtain the private Git repository or the portable archive plus `FEED_IT-history.bundle`. Keep the repository private. Run `git lfs install` only if future commits introduce LFS-tracked assets; this checkpoint does not require LFS.
2. Install Roblox Studio from Roblox, Blender 5.2 LTS or compatible, Python 3, and `uv`/`uvx`. Install the Studio and Blender MCP integrations with the developer's own accounts; follow `MCP_SETUP.md`. ForgeMCP is optional and requires the developer's own Forge authorization.
3. Open `FEED_IT.rbxlx` locally in Studio. Do not publish it. Confirm the saved source with `python tools/verify_project.py`.
4. Read `CONTINUE_HERE.md` and the full briefs. Work from the latest verified checkpoint, not a new Baseplate.

## Where the project lives

- `FEED_IT.rbxlx`: actual saved local game.
- `src/` and `default.project.json`: nine mapped Luau sources.
- `tools/`: verification, village build, lighting and asset scripts.
- `tests/`: Studio-only QA scripts and recorded result files. Temporary QA Scripts must never ship in ServerScriptService.
- `assets/blender/`: editable Blender model, source generator, GLB and preview. Current dragon is a **draft**.
- `evidence/`: actual saved Studio captures from prior passes.
- `references/user_briefs/`: verbatim directives; `references/images/`: supplied visual reference.
- `knowledge/`: art direction, visual research and toolchain notes.

## Two-developer rule

Use separate feature branches. Before editing, fetch/pull and read `CONTINUE_HERE.md`. Assign one owner at a time to `FEED_IT.rbxlx`; do not merge two independently edited place files. Prefer source changes in `src/`, then deploy and save in Studio, test and verify parity. The other developer can work on independent Blender assets, UI art or tests. Commit meaningful verified changes and update the handoff files at the end of each session. Push to the private remote when available. Never force-push or overwrite the other developer's unpublished place.

## Git and archive

No Git remote was configured at handoff. The repository retains its history locally. Current binary assets are small enough to store in ordinary Git; Git LFS is installed but not required for this checkpoint. Before large future assets, assess the private host's current file and LFS quotas. The portable archive contains a Git bundle so history can be restored without access to this computer. `backups/` remains local and is omitted from Git/archive; the saved current place and commit history are included.

To create a private GitHub remote: create an empty **private** repository on the new developer's account, then run `git remote add origin <private-repo-url>` and `git push -u origin main` from the verified checkout. Each collaborator authenticates with their own account. Do not add credentials to the repository.

## Restore from the archive without a remote

Unzip it. The `FEED_IT-history.bundle` file is a Git bundle containing the history. In an empty directory, run `git clone FEED_IT-history.bundle FEED_IT_Mutate_Your_Monster`, then check `git status` and open the place. The source tree inside the archive is also directly usable if Git is temporarily unavailable.

## Startup prompt for a friend's Codex

> Continue the existing FEED IT! project in this checkout. Read AGENTS.md, CONTINUE_HERE.md, CURRENT_STATE.md, MASTER_DIRECTIVE.md and the full latest brief under references/user_briefs/. Preserve FEED_IT.rbxlx and all working systems. Verify source/place parity and the local Roblox Studio/Blender MCP connections before editing. Work on a separate branch; coordinate so only one developer edits the place at a time. Fix and inspect the Eternal Guardian Blender draft first, then integrate it only with the owner's approved Roblox asset-upload permissions. Run relevant Play tests, save the place, update handoff evidence and commit verified work. Do not spend money or publish.

## 2026-12-12 active game-production checkpoint

Dragon and Longwei art is DEFERRED — REQUIRES FUTURE ARTISTIC RECONSTRUCTION. No dragon files were edited in this pass. Connected the correct local FEED_IT.rbxlx after the owner opened it; confirmed GameService, BossEncounter, Shared, VillageGenerator and EnemyAssets.BrambleGolem. Rollback: backups/FEED_IT_before_bramble_redirect_2026-12-12.rbxlx.

Implemented in BossEncounter: independent generated head articulation; timed two-arm anticipation, downstroke and recovery; final phase at 20% health; Ancient Rupture attack with 15-stud warning radius, 2.1-second telegraph and server-controlled 28 damage; impact timestamp. This is interim articulation of the existing generated segments, not the requested full custom rig or complete 15-clip library.

Fresh actual Studio Play: existing boss regression 9 PASS / 0 FAIL; new phase-three/motion/timing suite 5 PASS / 0 FAIL. Result: tests/boss-redirection-results.json. Actual screenshot: evidence/bramble-redirection-play.png (general running arena encounter, not a frame proof of the third-phase strike). Play stopped, no temporary QA Scripts left in Edit, local place saved. Local parity check: 9/9 mapped sources match. Rojo/Selene/StyLua unavailable. No new multiplayer, mobile, live persistence or device-performance claims.

Visual gate remains FAIL: golem requires a proper articulated custom model/rig and animation library; arena signage, architecture, UI theme and environmental composition remain below the reference. Scheduler still uses the old encounter/reset flow; the requested 900-second event system is NOT IMPLEMENTED. Next: build the non-dragon Bramble rig/animation pipeline with the existing concept, then connect animation events to damage and implement scheduled encounters without breaking feeding/rewards. Continue from the correctly connected local place; rediscover Studio ID each session.
