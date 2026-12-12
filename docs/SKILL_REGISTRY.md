# Skill registry

Upstream: SyphoDev-yt/roblox-ai-skills, branch `main`, commit `cf6891a952c9dff7c6d102fc4fcedac8947bb90c` (captured 2026-12-12). Full source and notices: `third_party/SyphoDev-roblox-ai-skills/`. Codex copies: `.agents/skills/`. All 18 upstream `SKILL.md` files and 7 source agent definitions were copied; no upstream installer was run.

| Skill | Purpose / FEED IT use | Dependencies or tools | Codex status |
|---|---|---|---|
| create-roblox-game | End-to-end project planning/build patterns | Many optional tools and services | Adapted; use only scoped relevant sections; full auto-run/publish flow conflicts with project gates |
| game-feasibility | Evidence-based concept feasibility | Local Python; current market data optional | Adapted; local audit usable |
| obsidian-brain | Persistent shared project memory | Markdown files; Obsidian optional | Adapted; use existing `knowledge/` vault, no Obsidian installation needed |
| roblox-3d-model | Blender modeling, creature route, geometry/texture/export | Portable Blender 5.2.5; Python bundled with Blender; optional external tools | Adapted; Blender MCP currently blocked; safe local Blender workflows possible |
| roblox-animation | Pose specs, custom rigs, previews | Blender; optional Roblox tools | Adapted; custom dragon/golem rigs need extension; not yet FEED IT verified |
| roblox-build-orchestrator | Stage ledger and task orchestration | Python; Claude-oriented agent assumptions | Adapted as workflow/ledger only; live Studio single-integrator rule retained |
| roblox-code | Luau architecture, tests, static checks | Roblox Studio; optional Rojo/Luau tools | Adapted; Studio MCP tool exists but reports zero connected Studios; Rojo/Selene/StyLua/Lune not on PATH |
| roblox-cutscene | Storyboards and in-engine cinematics | Blender and Roblox Studio tools | Adapted; Studio and Blender MCP connection blocked in this check |
| roblox-game-health | Live experience analytics | Published universe, API permissions, Roblox Open Cloud | Reference only; no live experience/API credentials configured |
| roblox-game-ideas | Current market-driven ideation | Web/search and local analysis | Adapted; research only, cannot replace FEED IT direction |
| roblox-liveops | Analytics, progression pacing, launch ops | Roblox Analytics, Lune/StyLua and published place | Adapted; production/live gates unavailable; do not fabricate metrics |
| roblox-map | Map specs, geometry/reachability validation | Python/Blender/Studio depending workflow | Adapted; existing project map tests take precedence |
| roblox-market-research | Competitor/comparable research | Web/search | Adapted; research-only |
| roblox-sfx | Source and verify audio assets | Creator Store/Studio, asset permissions | Adapted; no playback verification yet |
| roblox-skills-setup | Machine prerequisite audit | Python; upstream checker assumes Claude paths | Adapted; checker is read-only but false-negatives Codex/portable tools; do not run upstream install scripts |
| roblox-texture-gen | Roblox mesh texture workflows | Studio MCP and/or local generation dependencies | Adapted; dependent on connected Studio tools; unverified |
| roblox-ui | JSON-driven native Roblox UI workflows | Python and optional icon-generation/upload tools | Adapted; use project-native UI and verify in Studio |
| roblox-vfx | Effect specs, previews, Studio export | Blender, Python libraries and optional asset services | Adapted; inspect individual scripts; do not harvest or publish without review |

Inventory counts at intake: 18 skills, 7 agent Markdown briefs, 244 Python files, 99 Lua/Luau files, 32 JSON files. All source is retained. Count is not a claim that every script was individually executed or functionally validated. Static review found file writes, subprocesses, network access and asset upload/publish paths in the collection; scripts remain inert until reviewed and called for a specific workflow.
