# Observed performance

## Dragonhaven Reborn

The terrain bake reported 129,976 cells. Studio generation reported 1,401 village descendants, up from 1,056. Mobile safe UI measured 705×280 in Galaxy A06 simulation and 1080×752 on simulated iPad 9. The late 1×1 hidden viewport invalidates rendering benchmarks. No valid FPS or hardware result. Profile draw calls, frame time and memory with visible rendering before enabling streaming. Keep streaming off while client code assumes distant pickups and boss replicas are present.

2026-12-12 handoff: the rebuilt village returned 1,061 `FeedItWorld` descendants and an empty GenerationError. This is an instance count only. No FPS, memory, network, mobile device or extended-session measurement was performed for this save. Performance gate remains NOT TESTED.

2026-12-12 connected Aetherwild pass: generator returned an empty GenerationError and 949 descendants in `FeedItWorld` after regeneration. This is an instance count, **not** an FPS, memory or mobile performance benchmark. New land/forest and four-slot combat effects have no measured device frame time yet. Performance gate remains **NOT TESTED** for this saved revision.

2026-12-11 generated Bramble Golem pass: six textured MeshParts now replace the active procedural boss model. No new frame-time, memory, triangle-count, draw-call or mobile-device measurement was taken after this change. Performance gate remains **NOT TESTED** for the latest saved build. The older measurements below are historical.

2026-12-11 tree/HUD pass measurement: official SceneAnalysisService in one-client background Studio Play, spawn view, 1066×596 viewport: **1,972 instances, 705 Parts, 82 MeshParts, 217 Models, 127,680 visible triangles and 40 draw calls** (`tests/scene-results-art-pass-b.json`). The opaque pass accounted for 127,456 triangles and 25 draw calls; UI for 220 triangles and 11 calls. This predates the three sculpted starter food meshes and is one view, with no measured FPS and no mobile device hardware. Fifty-five cloned SnackTree models share one mesh/texture asset; actual decoded texture memory and low-end phone performance remain unmeasured.

Official SceneAnalysisService during a real one-player background Studio playtest: 1,467 scanned instances, 636 Parts, 62,839 triangles, 30 draw calls in the measured view. Client GameController heap: 74,828 bytes; total reported script memory: 1,934,546 bytes. See tests/scene-results.json.

These measurements predate Sunny Meadow, Pipseed, Thornheart and the lighting/material pass. They are historical baseline only; current-build instance count and frame time are NOT TESTED. The eight local PointLights have Shadows disabled; real low-end mobile impact remains unverified.

Five-second background RenderStepped sample: 75 frames / 5.001 seconds = 14.996 FPS; maximum interval 69.303ms. Studio was hidden/backgrounded. This does not establish foreground performance and is not a phone hardware benchmark. 30 FPS mobile / 60 FPS desktop targets remain unverified.

Bounded cosmetic work: companions update at at most 30 Hz, distance culling at 120 studs, maximum 16 rendered companions; at most 16 simultaneous burst objects, short Debris cleanup. Static props anchored; no companion Humanoids or replicated pet transforms. Future: pool effects, spatial index foods for larger regions, real device and multi-client stress profiling. No optimization success beyond observed metrics claimed.

The later food motion pass animates at most 24 nearby pickup models within 55 studs, at most 20 Hz, entirely on the client. `tests/food-motion-results.json` confirms the sampled server pivot stayed fixed. No frame-time or battery impact was measured; profile this on a representative affordable phone before accepting the effect budget.
