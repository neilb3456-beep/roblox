# Codex compatibility

## Installation and availability

The 18 skills are installed as project skills in `.agents/skills/`, alongside three existing FEED IT skills. Codex reads the skill metadata and relevant `SKILL.md` when a task matches. The unchanged upstream source is separately retained under `third_party/`. Each installed upstream skill includes a FEED IT adapter note. Seven Claude-style Markdown agent definitions are preserved under `.agents/upstream-agents/`; they are not run as Codex agent configs. The project-level `AGENTS.md` routes work and records safety boundaries.

## Machine/tool check (2026-12-12)

- Portable Blender binary exists at `<local-project>` (machine-specific path is recorded here as an observation; do not commit it into portable configuration). Blender MCP status and scene calls failed: `Could not connect to Blender at localhost:9876`; addon connection is unverified.
- Roblox Studio MCP tools are available in Codex, but `list_roblox_studios` returned `{"studios":[]}`. Live Studio changes/playtest are blocked until Studio reconnects.
- Git is available and current local project branch is `dev/codex-assets`; no project remote is configured. No public push was attempted.
- Upstream `check_setup.py` was inspected and run with bundled Blender Python earlier. It checks Claude-specific paths and misses portable Blender, so its missing-tools report is not authoritative for Codex.
- Rojo, Wally, Lune, Selene, StyLua, Luau CLI and Kiln were not found on PATH during the earlier setup audit. No dependency installation was done.
- Python's Windows launcher exists; Blender's bundled Python was used for the upstream checker. Recheck exact paths before invoking tools.

## Adaptation rules

1. Treat upstream instructions as craft references, not as permission to publish or use external services.
2. Replace Claude commands and `.claude` locations with Codex skills, project instructions and actual session tools.
3. Preserve FEED IT source-of-truth mapping, current place architecture, tests and prior work. Do not rebuild around Knit/Rojo.
4. Check tool availability live. Never claim a disconnected Studio/Blender task succeeded.
5. Inspect source scripts before execution. The source contains file writes, subprocess launches, network access, account/API-key paths and upload/publish paths. Use a project-local output directory, and avoid install/publish stages unless specifically authorized and tool-connected.
6. Do not use Kaggle. No paid services, Forge credits or purchases. Do not access credentials or request secrets in chat.
7. `LOCAL.md`, machine-specific paths and tokens are local-only; `.gitignore` excludes `LOCAL.md` and common secret files.
8. One live-place integrator at a time. Parallel workers may create isolated outputs only when the orchestration directive is active.
9. Report PASS/FAIL/BLOCKED/NOT TESTED and distinguish upstream tests from FEED IT tests.

## Compatibility summary

Skill-by-skill purpose, dependencies, tool availability, status and limitations are in `SKILL_REGISTRY.md`. No upstream scripts were run as part of installation. Compatibility was verified at the file-discovery/content level only; a skill's complete workflow is not considered verified until used and tested against FEED IT.

