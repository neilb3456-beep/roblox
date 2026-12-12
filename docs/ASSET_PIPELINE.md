# Asset pipeline

## Shared memory

`knowledge/` is the canonical Markdown project vault (the `obsidian-brain` method without requiring Obsidian). Start each work session by reading `CONTINUE_HERE.md`, `CURRENT_STATE.md`, `GAME_DESIGN.md`, `VISUAL_REVIEW.md`, relevant `knowledge/` notes, and the matching skill. Keep one canonical topic note. After a significant decision, update that note and the applicable project registry/report.

## Current hero asset: Eternal Guardian dragon

Existing files: `assets/blender/EternalGuardian/EternalGuardian.blend`, exported GLB, generator script and front/side/three-quarter render evidence. This is an incomplete draft, not production art and not integrated into Studio. The previous checkpoint recorded a seven-mesh export, 7 materials and 20,094 triangles; re-measure before relying on these counts. Preserve the current `.blend` and make a dated backup before substantive revisions.

## Adapted production stages

1. Read references and `knowledge/Art_Direction.md`; distinguish the statue Eternal Guardian from living dragon Longwei.
2. Inspect the Blender file and generator script; save a versioned working copy.
3. Block primary anatomy and validate front/side/three-quarter silhouettes.
4. Refine head, jaw, horns, mane, limbs, belly plates, tail and distinctive statue/live material treatment.
5. Build geometry and UV/texture data using a project-local reproducible workflow; document triangle/material/texture budgets.
6. Add rig/animation only after the form is validated; specify poses, timing, contacts, telegraphs, recovery and secondary motion.
7. Export a local GLB and run geometry checks / renders. Record tool version and exact command.
8. Inspect actual Roblox import and gameplay only when Studio is connected and asset upload requirements are satisfied. No upload/publish in the present disconnected state.
9. Record screenshots, checks, failures, fixes and next actions in `VISUAL_REVIEW.md`, `TEST_REPORT.md` and the appropriate knowledge note.

## Safety and outputs

Upstream scripts can write files, invoke tools, fetch web resources, and publish assets. Read a script and its arguments before execution; avoid broad harvesters, installers, network fetches, upload or publish stages by default. Store generated work under the relevant project asset directory, not upstream source. Keep original upstream examples attributed and never mistake them for finished FEED IT assets.
