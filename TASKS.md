# Current tasks — 2026-12-12

## Dragonhaven Reborn • 12 December 2026

Current gameplay commit **f1e1cf1** on public **dev/codex-assets**, verified against GitHub. Owner-only source lineage **6d4b3ae** on dev/owner-production. Fetch before editing. Older notes below are historical. The public branch has separate ancestry to protect restricted reference boards. Never push private history. See [collaboration](COLLABORATION.md), [current production notes](knowledge/Production_Pipeline/Dragonhaven.md) and [latest brief](MASTER_DIRECTIVE.md).

Open FEED_IT.rbxlx. Dragon art remains deferred. The first priority is to rerun StudioGameplayChecks with an active rendered client, press E and verify LastEat before starting the temporary Script. Review tests/dragonhaven-studio.json. Then check compact menus, the arena and multiplayer world rewards. The new Bramble GLB is offline only. Visual and release gates remain open.

Handoff priority: `CONTINUE_HERE.md` and `CURRENT_STATE.md` record the exact cross-computer continuation. The pending village source was deployed, rebuilt and saved with 9/9 parity; fresh map Play checks passed 6/6. The Eternal Guardian draft's neck was fixed and the 7-mesh GLB re-import passed, but its visual quality remains below the landmark target. Next: improve its anatomy/surface, obtain Studio asset-upload permissions and integrate it. Repeat gameplay, combat and boss suites after further map work. Keep Dragonhaven, Longwei, the 900-second boss cycle, animation and monetization as open requirements.

Current saved checkpoint: four-slot combat and first connected Aetherwild crossing. Next highest-priority work is a genuine island art pass: replace the visible circular coast seams, add varied dense forest, improve village buildings, create a memorable mountain/temple landmark, and inspect from the default camera and elevated Play view. Keep the six passing crossing checks and 19/9 gameplay/boss regressions. After geography, improve food/creature articulation, then Longwei and the 15-minute encounter system. ForgeMCP 3D costs 60 credits against 30 available; use native/procedural/Blender alternatives unless credits change. Do not spend or publish. Detailed evidence and open quality gaps are in `TEST_REPORT.md` and `VISUAL_REVIEW.md`.

Final spot-check evidence after the last visual edits: `evidence/village-hud-final-play.jpg` and `evidence/boss-panel-final-play.jpg`. Spawn sign is readable and boss HUD no longer overlaps status at the tested desktop viewport. Side-on close boss camera can still clip the boss at the viewport edge; arena sign needs reliable in-game verification. Rerun full suites if certifying these exact final visual edits rather than the prior integration revision.

Latest integrated pass: house/lab/power-station facades and sandstone boss arena added; HUD tightened with warm teal/amber type hierarchy and smaller controls; client-only near-boss camera fade prevents full-screen mesh obstruction. One-client Play after architecture/HUD deployment: gameplay 19/19, map 4/4, boss 9/9. Later small visual corrections restored the original sign renderer and reduced boss panel max width to 400; these were saved and visually spot-checked, with full suites not rerun after them. Actual evidence: `evidence/village-hud-integrated-play.jpg`, `evidence/arena-hud-integrated-play.jpg`, `evidence/boss-camera-fade-play.jpg`. Next: resolve inconsistent arena sign lettering, obtain a close-combat screenshot confirming boss panel spacing, refine camera fade and scene density, then work on articulated creature motion and full combat kit. M1 and visual gates remain FAIL.

M1 is incomplete. User explicitly rejected the previous visual presentation. Keep every functional system while raising the art quality.

Latest checkpoint: saved a six-part original Bramble Golem template and compatible animated boss module. Fresh Studio Play checks: boss 9/9, gameplay 19/19, map 4/4; actual screenshot `evidence/bramble-golem-generated-play.jpg`. The latest user directive is preserved at `references/user_briefs/final-definitive-master-directive.txt`; ancient temples, dragons, dynamic world bosses and larger fantasy regions remain roadmap requirements. Current M1 and visual gates remain FAIL. Continue with building/arena composition and HUD typography, then creature rigs and full combat kit.

Completed this pass: seven original creature mesh templates, one orchard tree mesh and three starter food meshes; compact portrait HUD and seven illustrated navigation controls; new Pets/Quests/Travel panels and server-validated travel; plaza inlay, garden edge and monument supports; client-only bounded food hover/turn with Reduced Motion reset; actual desktop/A06/scene/food Play captures. `tests/gameplay-results-food-meshes.json` has 19/19 passes; `tests/map-results-art-pass-b.json` has 4/4; `tests/food-motion-results.json` records client/server comparison. Saved place and all nine mapped Luau files match. Rollback copies exist before the lighting rescue and HUD pass. Rojo/Selene/StyLua remain unavailable, so Studio MCP deployment is authoritative.

Next in order:
1. Continue environment art: replace the twelve remaining simple food definitions and blocky buildings, improve the Meadow and route framing. Recheck navigation and collisions after every rebuild.
2. Rig and animate the one-piece creature meshes (blink, mouth, limbs, tail), then improve Pipseed, Thornheart and Bramble Golem silhouettes. Current whole-model bob is only an interim animation.
3. Refine the mutation panel and build the real four-slot responsive combat hotbar while implementing primary attack, two abilities per initial element and one gameplay ultimate.
4. Verify actual mobile touch input using a supported touch workflow; the Studio simulator's mouse-injection tool did not deliver clicks as touch events. Run the full UI state/resolution matrix.
5. Complete natural 10-minute journey, multi-client, live persistence, security and hardware performance gates. Record measured results and failures.

Do not mark any visual pass complete at the current quality. All later stages, families, bosses, marketing and launch items remain in the registry and original briefs under `references/user_briefs/`.

## Skill pipeline integration — session update

- DONE: Vendor upstream at commit `cf6891a952c9dff7c6d102fc4fcedac8947bb90c`; install 18 adapted Codex project skills; preserve seven agent briefs and notices; add registry, compatibility, asset pipeline and attribution docs; update `AGENTS.md` and knowledge vault.
- PASS: Blender 5.2.5 isolated primitive-mesh + render smoke check (224 triangles; PNG verified). Initial renderer enum mismatch fixed and rerun passed.
- BLOCKED: Studio MCP discovered zero connected instances; Blender MCP could not connect at localhost:9876. No live place/dragon integration occurred.
- NEXT: Recheck MCP connections; continue Eternal Guardian on a versioned copy, starting with silhouette/anatomy and reference comparison. Don't overwrite the only editable draft.

## Guardian revision v2 continuation

- DONE: preserved current modified dragon Blender file in a hash-matched backup; authored a separate v2 source, `.blend`, `.glb`, six review renders and reimport geometry report.
- FAIL visual gate: head/pillar proportions and detail still below target. UVs/textures, rig, animation, statue material weathering and Roblox import remain open.
- BLOCKED Studio Play verification: the connected Studio is an unrelated Untitled Experience cloud place. Open the local FEED_IT place before Studio integration.
- NEXT: refine dragon face and pillar composition from the observed close-up and plaza views, create UV/atlas, then build a distinct Longwei mesh and rig. Keep the v2 artifacts as a reproducible comparison checkpoint.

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
