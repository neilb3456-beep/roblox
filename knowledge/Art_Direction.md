# FEED IT visual direction — 2026-12-10

The user rejected the current pastel dashboard, sphere companions, plastic village and flat scene as an unfinished AI prototype. This is binding project feedback. Do not restore the rejected style. Preserve the working systems and the M1 roadmap while replacing weak art.

## Intended look

Premium stylized fantasy adventure simulator: warm edible village, sculpted creatures with clear silhouettes, tactile stone/wood/cloth, cool environmental shadows, small points of magical light, compact dimensional UI. Use original designs; professional Roblox references are principles, not asset sources.

## Lighting and materials

Pass A is installed in `tools/LightingPassA.luau`: Realistic lighting, global shadows, 16.2 clock, cool ambient, warm sun-facing color, restrained contrast/bloom/sun rays, atmosphere, sky and clouds. Do not boost overall exposure to hide geometry defects. Mobile quality and performance remain unmeasured.

Current material library is preliminary: Grass on village/meadow, Sandstone on rim and sidewalk, Cobblestone on roads, Wood/WoodPlanks on posts/counters, Slate on roofs, Glass on fountain water, limited Neon on lamp globes. Refine physically coherent colors and add original optimized textures only when available.

## Creature production standard

Mochi must read as a designed character in silhouette: joined anatomy, shaped torso, attached ears/horns/tail, expressive eyelids/eyes/mouth and controlled face poses. Nature, Fire and Electric forms need different profiles and attack motion, not color swaps. Pipseed and Thornheart are functional early models and remain art tasks. Body parts must connect through animation poses, including scale changes; inspect from the default camera and close-up.

## UI production standard

Replace broad cream panels and text-only controls with compact original icon navigation, creature portrait, clear XP/currency/objective and a real combat hotbar. Every visible control opens functioning gameplay. Keep safe insets and touch targets. Native StyleSheet is available; do not use generic web-card composition.

## Environment, animation and VFX

Build a denser arrival composition with layered path edges, sculpted structures, identifiable lab/market/portal, distinct food shapes and restrained local motion. Movement and attacks need anticipation, impact and recovery. Element effects must differ in motion and behavior. Budget effects for affordable phones; do not infer FPS from a hidden Studio window.

## Rejected observations and evidence

- `evidence/before-visual-overhaul.jpg`: green strip, washed-out surfaces, large text cards, simple foods and character.
- The strip was the back of the welcome sign in front of the spawn camera; a camera ray hit it. Moving the arch to z82 fixed the actual scene defect.
- `evidence/lighting-pass-a-play.jpg`: sky visible, shadows and material variation improved. Buildings, mascot and HUD still do not meet the visual gate.
- `evidence/thornheart-guardian-play.jpg`: guardian unlock and follow verified; geometry still reads as separated primitive components.
- `evidence/sunny-meadow-play.jpg`: adventure exists, but terrain and landmark craft remain weak.

Before/after comparisons use only real Studio captures. Record each art pass in `VISUAL_REVIEW.md` and retain the failed design as a regression reference. No category is certified at 8/10 yet.

## 2026-12-11 production note

The palette and portrait HUD are moving toward the intended identity. Seven one-piece native-generated creature meshes give Nature, Fire, Electric and hybrid forms different silhouettes; they still need rigging, eyelids and expressive motion. The orchard tree mesh and plaza inlay add detail, but the village still needs designed buildings, food props, signage, path-edge planting and a stronger camera composition. The current lower action deck is temporary until gameplay has a true four-slot combat kit. Keep the new dark-plum/cream/element-color system coherent and resist enlarging UI cards again. See `VISUAL_REVIEW.md` for the observed weaknesses and scores.

Three sculpted starter foods now show distinct collectible silhouettes in the actual spawn view. Continue that language across the remaining twelve foods, with careful per-food silhouette and readable scale. The generated Pepper should be refined because its current shape resembles an orange vegetable more than the named chili.
