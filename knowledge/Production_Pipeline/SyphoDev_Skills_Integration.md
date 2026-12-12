# SyphoDev Roblox AI Skills integration — 2026-12-12

## Intake

Upstream repository `SyphoDev-yt/roblox-ai-skills`, main SHA `cf6891a952c9dff7c6d102fc4fcedac8947bb90c`. Full tree pinned under `third_party/SyphoDev-roblox-ai-skills/`; 18 adapted project skills under `.agents/skills/`; seven original agent briefs under `.agents/upstream-agents/`. Notices and terms are retained. The project-level installation is discoverable; upstream Claude command assumptions are explicitly adapted.

## Tool observations

- Roblox Studio MCP tools are registered, but `list_roblox_studios` returned an empty list during the integration session. No Studio actions or place edits were made.
- Blender MCP status and scene calls could not connect to localhost:9876. The portable Blender executable was usable in background mode.
- Upstream `roblox-skills-setup` was inspected. It checks Claude-specific configuration and misses the project's portable Blender. Its installers were not run.
- No external dependencies, subscriptions, credits, uploads or publication were used.

## Pipeline smoke test

A temporary project-local Blender script created a jade test mesh, rendered `work/syphodev-smoke/smoke.png`, and emitted a mesh/render report using Blender 5.2.5 LTS: 114 vertices, 128 polygons, 224 triangles, render exists. First attempt failed because that build reports `BLENDER_EEVEE` rather than `BLENDER_EEVEE_NEXT`; changing to the detected engine passed. The capture is only a toolchain smoke render, not game art or gameplay evidence.

## Dragon workflow use

Read `knowledge/Art_Direction.md` and inspected `assets/blender/EternalGuardian/EternalGuardian_front.png` with the existing generator. The draft has an overly thin, sparse coil, primitive-looking head/limbs, and an obtrusive pillar silhouette; it fails the project's sculptural anatomy bar. No new dragon edits were applied in this integration pass because Blender MCP is disconnected and the editable draft was already modified at session start. Continue on a copied `.blend`/generator after reconnecting, with silhouette and anatomical mass review before surface detailing.

## Current handoff

See `docs/SKILL_REGISTRY.md`, `docs/SKILL_COMPATIBILITY.md`, `docs/ASSET_PIPELINE.md`, `docs/UPSTREAM_ATTRIBUTION.md`, and current `CONTINUE_HERE.md`. Live Studio/Blender connections must be rechecked before claiming asset production or place changes.
