---
name: roblox-testing
description: Verify FEED IT Luau changes with project checks and actual local Roblox Studio gameplay tests.
---

# Testing FEED IT

Start with `tools/verify.ps1`. Its filesystem and tool checks are useful, but a PASS there does not replace Studio Play. For a gameplay change, run the relevant temporary Studio test Script and inspect `TEST_REPORT.md`, console output, and actual behavior. The test scripts under `tests/` are never part of the shipped place.

Avoid the proven duplicate-module failure: do not `require(GameService)` from an MCP `execute_luau` call to inspect running state. The MCP execution context can have a separate module cache. Insert a temporary server Script into the running game, then read the resulting StringValue or console result. See `knowledge/Known_Failures/registry.md`.

For each failure, record reproduction, root cause, correction, original failing test, related regression result, and remaining limit. A one-player deterministic test cannot pass real multiplayer or live DataStore gates. Use actual screenshots for visual verdicts; never generated images as gameplay evidence. Stop optional tests after the concrete risk is covered.
