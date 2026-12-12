# Current state — 2026-12-12

## Dragonhaven Reborn • 12 December 2026

Current gameplay commit **f1e1cf1** on public **dev/codex-assets**, verified against GitHub. Owner-only source lineage **6d4b3ae** on dev/owner-production. Fetch before editing. Older notes below are historical. The public branch has separate ancestry to protect restricted reference boards. Never push private history. See [collaboration](COLLABORATION.md), [current production notes](knowledge/Production_Pipeline/Dragonhaven.md) and [latest brief](MASTER_DIRECTIVE.md).

Open FEED_IT.rbxlx. Dragon art remains deferred. The first priority is to rerun StudioGameplayChecks with an active rendered client, press E and verify LastEat before starting the temporary Script. Review tests/dragonhaven-studio.json. Then check compact menus, the arena and multiplayer world rewards. The new Bramble GLB is offline only. Visual and release gates remain open.

## Checkpoint

- Branch: `main`. Previous commit before this handoff: `8fadda9`. See `git log -1` for the new handoff checkpoint after packaging.
- Main place: `FEED_IT.rbxlx` (local, unpublished). Saved from Studio after synchronizing `VillageGenerator.lua`; `tools/verify_project.py` confirmed 9/9 source parity.
- Fresh Studio Play map checks after synchronization: 6 PASS, 0 FAIL. The actual spawn view was visually inspected this session; it remains a prototype.
- Current milestone: M1 incomplete. Visual quality gate FAIL.

## Implemented and locally checked

The existing game has a village and Sunny Meadow on one walkable connected landmass, nearby food and server-owned feeding/progression, six discoverable mutations, elemental combat and a four-slot hotbar, a moving Bramble Golem, guardian/pet work, travel and recovery, HUD and journals. The prior isolated runs recorded gameplay 19/19, combat 6/6, boss 9/9, map 6/6. These are single-client Studio checks, not multiplayer or production certification. See `TEST_REPORT.md` for precise conditions.

## New work in this handoff

- Preserved the exact latest directive, earlier pasted attachments, and stone-golem reference image inside the project.
- Synchronized and rebuilt the pending village architecture source; saved the local place with no generation error and 9/9 mapped source parity.
- Built an original Blender Eternal Guardian **draft** using Blender MCP, then corrected the neck geometry through Blender background scripting. Editable `.blend`, `.glb`, source script and three review views exist under `assets/blender/EternalGuardian/`. GLB re-import in Blender passed: 7 merged mesh objects, 7 materials, 20,094 triangles, 12.95 × 14.57 × 27.35 m. The face and surface sculpting remain below target; the asset is not accepted or imported.
- ForgeMCP responded with 30 credits. 3D generation costs 60, so no Forge generation or credits were used.

## Open and unverified

- The world still reads as connected circular shelves. Dragonhaven, palace, temple, waterfalls, landmark statue and diverse living environment are not complete.
- Longwei, 900-second rotating world bosses, boss Join Battle, premium audio, live monetization, secure receipts and full cinematics are not implemented.
- Real multiplayer, live DataStore, touch input, actual mobile hardware performance and natural ten-minute player journey remain NOT TESTED.
- Studio asset upload scope probe failed: `asset:read` and `asset:write` are not enabled in Studio MCP Permissions. The local place has `PlaceId=0` and `GameId=0`. Import of the Blender GLB is BLOCKED until the owner grants the scopes, approves an upload folder, and consents to permanent user-owned asset creation.
- Blender MCP connects to a local Blender 5.2.5 LTS instance via `uvx mcp-for-blender`. This Codex chat did not hot-load Blender tools, so a portable Python MCP runner is included. Blender must be installed and running with the add-on on the next computer.

## Next task

Improve the anatomy and surface design in `assets/blender/EternalGuardian/build_guardian.py`, regenerate and inspect front/side/three-quarter renders, then obtain the specific Studio asset-upload permissions. Import and inspect in actual Studio Play. Continue environment art only after the place is backed up.

## 2026-12-12 session addendum — skills integration

Local branch is `dev/codex-assets` at the existing project checkpoint; upstream skill source pinned at `cf6891a952c9dff7c6d102fc4fcedac8947bb90c`. Installed 18 Codex project skill copies, preserved original source/notices and seven upstream agent briefs, added four skill integration docs, updated project routing, and recorded the canonical pipeline note under `knowledge/Production_Pipeline/`. Blender portable smoke model+render passed after correcting the renderer enum. This did not test Roblox gameplay. Current MCP check found zero connected Studio instances and Blender MCP localhost:9876 unavailable; no live place edits were made. Full details: `docs/SKILL_COMPATIBILITY.md` and `knowledge/Production_Pipeline/SyphoDev_Skills_Integration.md`.

## 2026-12-12 guardian revision v2 — Blender only

Created a separate deterministic source and editable model under `assets/blender/EternalGuardian/revisions/guardian_v2/`. The original modified `EternalGuardian.blend` was backed up to `backups/EternalGuardian_pre_revision_2026-12-12.blend`; SHA-256 matched at backup time and the original was not overwritten. Changes include a wider continuous coil, larger sculpted skull and jaw, carved belly plates, stronger shoulder/palm masses, layered jaw mane, horn roots and fangs. Actual local front, side, rear, three-quarter, head close-up and plaza-view renders are in the revision folder. Reimported GLB: 8 meshes, 25,614 triangles total, largest mesh 12,396 triangles. This is an anatomy revision, not an accepted final asset: the head remains cartoon-like, pillar dominates the composition, and one fang submesh has no UV layer. No reference dragon plates were found in the project; comparison used the existing draft and written art direction. Studio MCP is connected to an unrelated cloud place named Untitled Experience, so no asset was installed or gameplay-tested. Blender MCP remains disconnected; Blender background rendering and export passed.

## 2026-12-12 reference-driven v3 studies

Recovered the new user collage unchanged at `references/dragon/user_reference_board.png`; eight exact panel crops cover dragon head, turnaround, limbs, surface and world references. Source directive preserved as `references/user_briefs/visual-reconstruction.txt`. The collage is only 950 x 319 pixels; no full-resolution plates or exact silhouette-match score are available.

Produced three grey skull studies A/B/C with separate Blender sources and nine rendered views, then a refined C skull with flatter cranial planes. Study C is the provisional foundation because its shorter muzzle and heavier jaw/brow suit a guardian, while B is too slender; none is accepted as final. Created two v3 monument studies with the reconstructed head: narrow-column A and sweeping B, each with editable `.blend`, `.glb` and seven renders. Files: `assets/blender/EternalGuardian/revisions/guardian_v3/`. Comparison sheet: `v2_v3_comparison.png`; skull sheet: `head_studies_contact_sheet.png`.

GLB reimport PASS: A has 30,626 triangles, B has 28,370; both have 8 meshes and largest mesh 16,592 triangles. Both exceed the approximate 24k statue budget. Visual gate FAIL: cranial surfaces remain too smooth, brow/eye connections need sculptural integration, limbs remain too thin, and B reveals an overly tubular torso. UV layout, checker inspection, texture baking, rig and animation are NOT COMPLETE. No final variant selected. Blender reported denied writes to its user thumbnail/extension cache, but project saves, renders and reimports completed. Studio remains connected to the unrelated Untitled Experience; FEED IT import and Play verification are BLOCKED. Original unstaged asset and v2 are preserved.

Next action: refine C's eye sockets, nasal/cheek transitions and mouth hinge; reconstruct shoulder/hip/limb anatomy before adding any surface detail. Use the actual recovered panels. Then compare A/B at player distance, choose a composition, complete UV/texture maps, reduce measured geometry and verify in the correct local FEED_IT place.

## Active production redirection

Dragon/Longwei art: DEFERRED — REQUIRES FUTURE ARTISTIC RECONSTRUCTION. Do not resume dragon anatomy, topology, textures, rigging or renders without explicit authorization. Preserve all revisions. Current priority is the correct FEED IT Studio connection, Bramble Golem model/rig/animations/encounter, feeding and starter creatures, then 900-second boss scheduling and Dragonhaven/UI. Binding brief: `references/user_briefs/production-redirection.txt`.

## 2026-12-12 active game-production checkpoint

Dragon and Longwei art is DEFERRED — REQUIRES FUTURE ARTISTIC RECONSTRUCTION. No dragon files were edited in this pass. Connected the correct local FEED_IT.rbxlx after the owner opened it; confirmed GameService, BossEncounter, Shared, VillageGenerator and EnemyAssets.BrambleGolem. Rollback: backups/FEED_IT_before_bramble_redirect_2026-12-12.rbxlx.

Implemented in BossEncounter: independent generated head articulation; timed two-arm anticipation, downstroke and recovery; final phase at 20% health; Ancient Rupture attack with 15-stud warning radius, 2.1-second telegraph and server-controlled 28 damage; impact timestamp. This is interim articulation of the existing generated segments, not the requested full custom rig or complete 15-clip library.

Fresh actual Studio Play: existing boss regression 9 PASS / 0 FAIL; new phase-three/motion/timing suite 5 PASS / 0 FAIL. Result: tests/boss-redirection-results.json. Actual screenshot: evidence/bramble-redirection-play.png (general running arena encounter, not a frame proof of the third-phase strike). Play stopped, no temporary QA Scripts left in Edit, local place saved. Local parity check: 9/9 mapped sources match. Rojo/Selene/StyLua unavailable. No new multiplayer, mobile, live persistence or device-performance claims.

Visual gate remains FAIL: golem requires a proper articulated custom model/rig and animation library; arena signage, architecture, UI theme and environmental composition remain below the reference. Scheduler still uses the old encounter/reset flow; the requested 900-second event system is NOT IMPLEMENTED. Next: build the non-dragon Bramble rig/animation pipeline with the existing concept, then connect animation events to damage and implement scheduled encounters without breaking feeding/rewards. Continue from the correctly connected local place; rediscover Studio ID each session.
