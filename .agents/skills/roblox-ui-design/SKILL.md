---
name: roblox-ui-design
description: Improve FEED IT's native Roblox HUD, icon navigation, mutation inventory, and device layouts using actual Studio screenshots.
---

# UI design in the running game

Read `VISUAL_REVIEW.md` for sampled video observations and current weaknesses. Inspect the current Play-mode UI at desktop, phone landscape, and tablet sizes before changing it. Keep navigation compact and functional, use original icons with a consistent outline and depth system, and make mutation silhouettes and elemental states readable without color alone.

Treat actual Studio UI instances and StyleSheet rules as the source of visual truth. Capture the same camera/menu state before and after a major change. Inspect text clipping, input blockers, cooldown states, and thumb-control clearance. The prior Galaxy A06 overlap required a compact StyleQuery selector using `@Compact >> #Name` and explicit baseline font sizes; see `knowledge/Known_Failures/registry.md`.

Keep a new control hidden until its gameplay action exists. Record the screenshot path and remaining visual weakness in `VISUAL_REVIEW.md`. A mockup or rendered concept is never gameplay evidence.
