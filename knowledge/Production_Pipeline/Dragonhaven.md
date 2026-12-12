# Dragonhaven Reborn • 12 December 2026

The public branch is dev/codex-assets. The old GitHub main is a separate ZIP-based project. The original working folder remains on dev/owner-production. Keep its ancestry and reference boards private. Compare a new shared tip against the last verified public commit before porting local changes. Never replace a collaborator's new files with a private snapshot.

## Reproduction

Open the tracked FEED_IT.rbxlx directly. Its terrain is already baked. Do not run the bake on top of it. In an empty-terrain pre-bake backup, apply tools/LightingPassA.luau in Edit, run tools/BakeDragonhaven.luau once, install src/ServerStorage/VillageGenerator.lua, then run tools/BuildVillage.luau in Edit. Wait for regeneration. Verify the gate and street, the world pivot, 81 pickups and the walking route. Save locally. Avoid relying on an immediate generation result after changing Source. It may describe the previous render.

The 4-stud voxel surface was about two studs above the initial occupancy model. The corrected floor measures Y 0.65625 in the tested locations. Keep the actual measured heights in tests/DragonhavenTraversal.server.lua. The mountain backdrop extends beyond the current gameplay recovery envelope. Author a navigable trail before expanding that envelope.

## Runtime

The beginner Bramble encounter remains available between server-relative 900-second windows. Announcement precedes the window by 60 seconds and preparation by 15. The 180-second encounter uses 840 HP, credits prior beginner damage, retains the existing contribution rewards, then returns to 420 HP after 30 seconds. New server starts reset the schedule. No cross-server alignment, rotation, client control over time, paid boosts or purchase activation. Combat still uses the generated Studio segments.

Run each tests/*.server.lua separately in a fresh local Play server as a temporary Script after character load. Press E with the client focused before StudioGameplayChecks. Collect the result StringValue from workspace and stop Play. BramblePhaseThree uses BramblePhaseThreeQA. WorldClock advances a controlled timeline in a disposable Play session. No QA Script belongs in Edit. Use the same profile adapter as the current local place. Rerun tools/verify_project.py after saving.

## Follow-up

Refine the angular skyline, smooth the arena sign backdrop, replace the visible battery stacks, add navigable terrain terraces and replace the remaining geometric storefronts. Paint and validate Bramble V2 before any authorized Studio import. Use the original procedural materials in assets/materials after upload clearance. Preserve dragon deferral and existing progression IDs. Keep one writer per place.
