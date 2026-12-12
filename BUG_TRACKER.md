# Bugs and repairs

## Dragonhaven Reborn defects

- P1 OPEN. In a new native-E run, FeedItQAResult failed initial XP and DNA. Additional attempts showed camera viewport 1×1. Rendering or input focus suspected. Recheck on an active viewport. Do not substitute S.Feed for native E.
- P1 FIXED in the A06 simulation. At 705×280 safe area, boss and objective overlapped the hotbar. Repositioned the top panels, reduced the bottom deck and added a two-row menu. Opened the mutation panel. Smaller screens still need checks.
- P2 FIXED in the same simulation. World join entered the electric orchard with the camera facing away. Land along the arena axis, wait for replication and reset camera yaw over two render steps. No camera override with Reduced Motion.
- P2 OPEN. Tablet close approach still crowds the boss nameplate. Long-range recovery envelope excludes the new scenery. Art and bounds need a further pass.

2026-12-12 B022 (P1 asset, PARTIALLY FIXED): the first Blender Eternal Guardian draft had a tall neck spike caused by accumulating the neck offset from the previous point rather than a fixed base. Corrected the source and regenerated front/side/three-quarter views; the spike is gone. The face and body surface still look too simple for the required landmark, so the visual defect remains OPEN. GLB re-import in Blender passed, but Studio import is blocked by missing asset scopes and upload-folder approval.

2026-12-12 B019 (P1 map, FIXED): first connected-island traversal test found a Sunstone at x=192 blocking the path. The Meadow sunstone placement now offsets any stone near the crossing; same six map checks pass in fresh Play. B020 (test isolation, RESOLVED): running map and gameplay QA in the same Play session invalidated the native-E feed precondition (17/19); a fresh session with verified E feed passed 19/19. The same mixed session's boss test missed one hit (8/9); a fresh boss session passed 9/9. Keep these suites isolated. B021 (P1 visual, OPEN): elevated Play view still shows connected circular shelves, sparse vegetation and unfinished temple/architecture. B005 visual rejection remains open.

| ID | Severity | Reproduction / cause | Correction and status |
|---|---|---|---|
| B001 | P0 | Village rotated after procedural regeneration; rotated first part supplied pivot | Identity origin + explicit WorldPivot; map/gameplay tests PASS |
| B002 | P2 | Galaxy A06 objective covered action deck | Compact StyleQuery descendant selector and baseline text sizes; screenshot PASS |
| B003 | P1 | Original Big Bite stationary | Moving Bramble Golem with pursuit, telegraph, phases and rewards; boss suite 9 PASS; multiplayer pending |
| B004 | P1 | No bounded adventure or fall recovery | Sunny Meadow, level gate, seed/enemy objective and fall recovery; Meadow 8 PASS; natural journey pending |
| B005 | P1 visual | User rejected generic HUD, primitive geometry and sphere-like creatures | OPEN. Full art/UI overhaul required; first lighting/material pass does not close this |
| B006 | Tooling | MCP requiring live GameService created separate module cache/remotes | Use temporary runtime Script for QA; never require gameplay services directly through MCP. One accidental repeat was cleared by Play restart |
| B007 | Tooling | Studio MCP disconnected after Studio process exited | Reopened existing local place in hidden Studio window; newly discovered ID; plugin warned of version change; monitor instability |
| B008 | P2 | Green strip obscured upper sky in spawn captures | Raycast hit back of welcome sign at z64; moved arch behind camera to z82. Actual Play capture shows clear sky |
| B009 | P2 | Guardian first appeared buried and crowded right edge | Raised/scaled/repositioned follow offset; new Play screenshot inspected; further character art required |
| B010 | Tooling | First gameplay regression after map test had two failures | Native E-key precondition was missing; fresh Play, actual keypress, rerun 16 PASS |
| B011 | P2 | First illustrated navigation pass placed icons over labels | UIPadding shifted icon children; right-aligned labels with right padding. Real desktop Play screenshot and Quest/Travel clicks PASS |
| B012 | Tooling | Mouse injection reported success on Galaxy A06 simulator but did not trigger touch toggle | Simulator capture confirms visible layout only; actual touch action remains NOT TESTED. Use supported touch workflow or device before mobile gate |
| B013 | Tooling | Native mesh generation failed in Play with “Model generation should only be called from the server” | Retried from Edit mode; SnackTree generated, stored under EnvironmentAssets, cloned in village, and saved. No unresolved generation error |

No failing assertion was deleted or weakened.

2026-12-11 additions: B014 (tooling, resolved): Studio exited normally before the generated six-segment boss was saved; generated asset IDs allowed re-insertion, `tools/AssembleBrambleGolem.luau` rebuilt the template, and the place was saved before tests. B015 (test procedure, resolved): first broad rerun omitted native E-key setup (17 pass / 2 fail); fresh Play with E passed 19/19. B016 (P2 visual, OPEN): post-reassembly boss arena screenshot showed blank title on the large banner; inspect live billboard rendering, then replace the crude banner during arena art pass. B005 remains OPEN.

B017 (P1 visual, mitigated): a close boss chase placed the player camera inside the non-colliding mesh and hid the entire arena. `GameController.client.lua` now applies a bounded client-only fade when the camera is within 6.5 studs of the boss torso. Actual Play screenshot confirms restored avatar/world visibility; ghosted mesh effect needs refinement. B018 (P2 visual, mitigated): boss HUD overlapped the status card by 18 logical pixels at the tested viewport; reduced max width to 400, yielding an 11-pixel measured gap. Final combat screenshot at other device sizes remains unverified. B016 remains OPEN: experiments with SurfaceGui and BillboardGui gave inconsistent or clipped lettering in camera-override captures; original SurfaceGui was restored and the spawn FEED IT! sign rendered correctly in default-camera Play.

P1 Dragonhaven. First terrain pass exceeded vertical array at line 58. Raised and capped height. Next Play had 2/6 map failures and buried paths (reborn_gate1.jpg). Voxel surface at Y 2.766 instead of 0.65. Offset bake by half a cell and rechecked 5 locations at 0.65625. Play 6/6 after correction (reborn_gate2.jpg).
