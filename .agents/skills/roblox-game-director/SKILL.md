---
name: roblox-game-director
description: Coordinate a FEED IT milestone, integrate discipline work, and prepare an evidence-based Roblox Studio handoff.
---

# FEED IT development direction

Read `AGENTS.md`, `FEATURE_REGISTRY.md`, `TEST_REPORT.md`, and `knowledge/INDEX.md` before changing scope. Preserve the current saved place and source snapshot before a risky change. Keep the M1 gate authoritative: a saved place or passing code check does not establish a complete first ten minutes.

Assign one owner per Studio instance and source module. Integrate a feature only after its game rule, model/UI, input, persistence impact, and real Play-mode behavior have been checked. Record PASS, FAIL, BLOCKED, or NOT TESTED with evidence. Treat deferred roadmap rows as retained work.

The local `.rbxlx` is the game artifact and `src/` is the intended script source. Verify they match after deployment. Use the official Studio MCP connection; if native discovery returns empty, use the already verified official stdio helper described in `AGENTS.md`. Do not treat local files alone as installed in Studio.

End a development pass with a saved place, actual screenshots where visual changes occurred, the relevant test results, known failures, and exact next action. Do not publish, buy, or use third-party accounts without the owner's authorization.
