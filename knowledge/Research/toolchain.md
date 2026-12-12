# Local source and verification workflow — 2026-12-10

The current place is a saved local `FEED_IT.rbxlx`. Eight mapped script files in `src/` are deployed through the official Studio MCP bridge. The village and meadow geometry are generated in Studio from `VillageGenerator.lua`; a Rojo build would only cover mapped scripts, not reproduce the complete saved world. `default.project.json` is a provisional Rojo map, not an active live-sync connection.

`tools/verify.ps1` runs the available local checks: parses the project map, confirms all mapped files exist, and compares each saved place `Source` field with its local file. It reports missing tools as BLOCKED. It does not claim that recorded Studio test artifacts are fresh gameplay runs. Run the Play-mode suites separately after a gameplay change.

Tool inventory checked on this Windows host: Git available; Rojo CLI, Luau CLI, Lune, Selene, StyLua and Rokit absent from `PATH`. None was installed. Rojo v7's [project format](https://rojo.space/docs/v7/project-format/) says `$ignoreUnknownInstances` defaults to true on nodes without `$path`; preservation flags were added to the existing DataModel/service/folder nodes. Do not run a live sync until a fresh backup and preview confirm it will not remove manually managed content. [Rojo sync details](https://rojo.space/docs/v7/sync-details/) explain file-to-instance mapping and limitations.

The [Codex project skill location](https://developers.openai.com/api/reference/cli) is `.agents/skills/`; each skill needs a `SKILL.md` with YAML `name` and `description`. Three small skills are present and passed the installed `quick_validate.py` validator. New Codex sessions can discover project skills; this check does not prove current-session auto-activation.

Next safe upgrade when tooling has a clear benefit: verify a pinned Rojo release and its plugin against a copied place, compare the built project with the saved world, then introduce live sync only after its deletion preview is clean. Add Selene/StyLua only after confirming compatible versions and a baseline diagnostics plan; do not treat tool installation as a gameplay milestone.
