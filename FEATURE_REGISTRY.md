# Complete requirement registry

Dragonhaven Reborn • IN PROGRESS. Terrain bake, garden paths, lantern gates, lighting, menu badges, bite arc, reaction and per-server Bramble event integrated. 900-second timing verified against synthetic deadlines. Roster rotation, custom-rig playback, final material assignment, multiplayer, natural-duration timing, live data and mobile release checks remain open. See MASTER_DIRECTIVE.md for the full roadmap.

2026-12-12 binding extension: `references/user_briefs/legendary-evolution.txt` supersedes earlier island and monetization policy. Aetherwild is to become one dense connected fantasy island with Evergrove, meadows, Whisperwood, Dragonspire, Emberfall and Celestial Sanctuary. Current status is **PARTIAL**: the existing village and meadow are connected by a solid wooded saddle with level-5 walking access; other named regions and substantial terrain/architecture remain **NOT IMPLEMENTED**. The four-slot elemental combat/one ultimate prototype is installed and passed six server checks, but art/audio and full movesets remain **PARTIAL**. Longwei, a 15-minute rotating world-boss scheduler, further legendary bosses, detailed temples, NPC activity and the Robux shop are **NOT IMPLEMENTED**. Optional clearly described gameplay boosts are now allowed by the user, subject to free-game balance; paid random rewards remain disallowed. No product IDs, purchases or real-price UI exist. See `BOSS_REGISTRY.md`, `MONETIZATION.md`, `TEST_REPORT.md`, `VISUAL_REVIEW.md`. Older rows below are historical where this dated status differs.

Later 2026-12-11 status: Snack Village facades and arena materials/columns improved but are still below final art standard; HUD colors, spacing and text hierarchy improved but full four-slot hotbar remains absent. Close boss camera obstruction is mitigated by client-only fade, not fully polished. One-client Play integration checks 19 gameplay / 4 map / 9 boss passed before final sign/panel visual tweaks. Evidence in `evidence/village-hud-integrated-play.jpg`, `evidence/arena-hud-integrated-play.jpg`, `evidence/boss-camera-fade-play.jpg`. M1 functional and visual gates still FAIL. Ancient temples, dragons and all later content remain planned requirements.

2026-12-11 definitive scope: `references/user_briefs/final-definitive-master-directive.txt` is the complete source for numbered requirements 1–132. It retains all earlier requirements and adds a fantasy world, ancient temples, six legendary dragon concepts, dynamic world-boss lifecycle/entrances, regional lighting and deeper exploration. These are **planned**, not implemented. The current M1 remains FAIL. The active Bramble Golem now uses a six-part original textured mesh template with procedural limb posing; its moving/damage/reset behavior passed 9/9 single-client Studio checks, while full cinematic entrance and world-boss scheduler are not implemented. Gameplay 19/19 and map 4/4 passed after this asset change. Actual screenshot: `evidence/bramble-golem-generated-play.jpg`; visual gate still FAIL. Do not interpret an older row as cancelling the definitive brief.

The user's master prompt sections 1–93 and the visual overhaul brief remain authoritative. Original pasted briefs are preserved in `references/user_briefs/`. This registry groups related requirements without cancelling any. P0 = environment verification; P1 = M1 vertical slice; P2 = visual excellence; P3 = content expansion; P4 = production hardening; P5 = launch preparation. “Partial” is not accepted or complete. Evidence references are local files; no percentage completion is claimed. Later dated status updates below supersede older table rows.

| Requirement | Phase | Current status | Evidence / outstanding verification |
|---|---|---|---|
| Official Studio connection, inspection, instance/script editing, Play, save | P0 | Implemented and exercised | FEED_IT.rbxlx; official stdio bridge; native discovery sometimes empty |
| Source control, versioned backups, rollback, exact handoff | P0–P5 | Ongoing | backups/, AGENTS.md, CHANGELOG.md; checkpoint each session |
| Both reference videos: actual gameplay frames, requested time ranges | P0/P2 | Sampled visually | VISUAL_REVIEW.md; partial motion review, muted audio |
| ForgeGUI/Codex compatibility, costs, licensing and authorization | P0 | Researched; integration deferred | TOOL_RESEARCH.md; separate account key/credits needed; no purchase |
| Native free models/UI/effects; Creator Store, Blender/meshes alternatives | P0/P2 | Procedural/native route active | Original source; Blender not found in initial checks; imported assets not used |
| Snack Village circular plaza, FEED IT monument, buildings, lab, food market | P1/P2 | Partial environment installed | VillageGenerator.lua; evidence/village-overview.jpg; visual gate FAIL |
| Pet sanctuary, upgrade station, collection showcase, quest NPCs, portal area | P1/P2 | Mostly planned | Lab/market scenery exists; interactive stations/NPCs still required |
| Boss entrance, training area, leaderboards, natural paths and signage | P1/P2 | Partial | Arena and signs exist; training/boards not implemented |
| Trees, rocks, flowers, composed lighting/materials, elevated/gameplay views | P1/P2 | Partial original geometry | Actual screenshots; richer geometry and composition required |
| Floating food, rotating collectibles/signs/portals, ambient particles/NPC idles | P2 | Planned | Creature animation exists; environmental motion largely absent |
| Expressive rounded starter, silhouette, face, limbs, idle/feed/growth animation | P1/P2 | Prototype implemented | Creature.lua and client animation; actual gameplay screenshots |
| Six meaningful stages: Tiny Blob, Hungry Chomper, Elemental Beast, Hybrid, Mega Titan, Cosmic Devourer | P1/P3 | Growth scaling and six forms only | Stage-specific evolution geometry not implemented |
| Modular horns, wings, tails, armor, claws, cores and faces | P1/P3 | Partial | Six prototype appendage combinations; richer module system pending |
| Three initial elemental families; six visually/mechanically distinct mutations | P1/P2 | Partial playable | Nature/Fire/Electric, six forms and harvest abilities tested; combat depth insufficient |
| Ice, Mechanical, Cosmic; palettes, body parts, movement, auras, sounds, attacks | P3 | Planned | Not cancelled; initial quality gate first |
| Plasma Beast, Bioelectric Guardian, Wildfire, Cryo Mech, Inferno Titan, Celestial Guardian | P3 | Planned; first three have prototype analogues | Current Plasma Puff/Stormbud/Sunflare do not fulfill final designs |
| 20+ mutations, rarity, mastery and advanced discovery combinations | P3 | Planned | Six prototypes only |
| Twelve or more foods, server consumption, visible growth, XP, coins | P1 | Implemented; tested subset | 15 food definitions / 81 pickups; gameplay-results-visual-pass.json |
| Active passive growth, wins, food discoveries, mutation mastery, region unlocks | P1/P3 | Partial | Journal and unlock flag exist; passive growth/mastery/wins systems pending |
| Level 1–15 meaningful M1 progression, then level 100 content | P1/P3 | Formula implemented, experience incomplete | Boundary tests 1–100; no validated 10-minute journey |
| First food 10–15s, growth 30s, mutation ~1m, ability ~2m, challenge <5m | P1/P2 | NOT TESTED as natural journey | Automated test acceleration is not experience timing |
| M1 full 10-minute journey: lobby→food→mutation→adventure→hybrid→guardian→boss→next objective | P1/P2 | Incomplete | Meadow/guardian/pet now installed; ultimate and natural pacing absent |
| Compact left navigation: Shop/Mutations/Collection/Pets/Quests/Teleport/Settings | P1/P2 | Partial text menus | Replace with original illustrated icon controls; all visible actions must function |
| Original button icons, labels, outlines/shadows, hover/press animation, audio | P2 | Style hover/press colors only | Visual gate FAIL; illustrated icons/audio pending |
| Top level/XP/growth/coins/objective with animated counters and custom currency icons | P1/P2 | Live data partial | XP tween/live labels work; icons/counter animation incomplete |
| M1 primary + two abilities per element; four-slot M1/E/R/F hotbar and mobile/controller | P1/P2 | One Q/Y/touch ability per form only | No full hotbar/primary attack yet |
| Ability glyphs, bindings, cooldown/locked/ready states, ultimate charge | P1/P2 | Text cooldown/lock only | Need distinct icon artwork and charge system |
| Mutation inventory ViewportFrames, silhouettes, clues, rarity, requirements, equip/mastery | P1/P2 | Partial native inventory | Live 3D previews/silhouettes/clues/equip; rarity/mastery refinements pending |
| Food journal, settings, responsive safe areas and sensible anchors | P1/P2 | Partial functional | Food/settings tabs; phone collision fix; final matrix incomplete |
| Boss name, health, timer, contribution, warnings, rewards | P1/P2 | Implemented in latest encounter | Boss HUD awaits full visual matrix and animated health refinement |
| 1920×1080, 1366×768, phone landscape, tablet; large values/names/cooldowns/notifications | P2/P4 | Partially tested | Actual phone/tablet checks; full resolution/state matrix pending |
| Sunny Meadow complete adventure, edible objects/enemies/obstacles/objectives/rewards | P1/P2 | Partial playable | Six unique seeds, two mobile Bramblelings, one-time reward and return; visual and natural journey gates FAIL |
| Fruit Forest and Bramble Cavern polished before further regions | P3 | Planned | No completion claim for cave scenery |
| Electric City, Frozen Valley, Molten Mountain, Mechanical Wasteland | P3 | Planned | After first-region visual gate |
| Alien Planet, Cosmic Realm, Devourer's Throne | P3 | Planned | After earlier stages |
| Region requirements, safe spawns, checkpoints, boundaries, stuck/fall recovery | P1/P4 | Partial | Spawn and fall recovery; checkpoints/locked travel pending |
| Responsive hit detection/range/damage/cooldowns/animations/audio/impact per attack | P1/P2 | Partial | Server ability cooldown and boss damage; projectile/melee systems pending |
| Fireball/flame wave/meteor/inferno; lightning/chain/dash/storm; seed/vines/thorns/forest | P1/P3 | Planned full combat kits | Existing harvest skills only prototypes |
| Mastery-scaled attacks, readable distinct effects and bounded rendering | P2/P3 | Bounded generic effects only | No mastery effects; no claim of distinctive full combat |
| One M1 guardian; six guardians with silhouettes, following, attacks and visibility | P1/P3 | Thornheart functional prototype | Meadow unlock, client follow/toggle, server bonus damage; art/attack animation and five others pending |
| Separate earnable pet, deterministic collection/achievement requirements, no paid randomness | P1/P3 | Pipseed functional prototype | Meadow clear grants pet, local follow/visibility; broader collection/art pending |
| One cinematic ultimate: anticipation/camera/animation/impact/audio/outcome/recovery | P1/P2 | NOT IMPLEMENTED | Brief transformation FOV pulse is not an ultimate |
| Cosmic black hole/orbit/devour/shockwave and five other elemental ultimates | P3 | Planned | Include reduced motion/effects and death cancellation |
| Bramble Golem moving/targeting/telegraph/damage/phases/recovery/reward encounter | P1/P2 | Local one-client encounter tested | BossEncounter.lua; tests/boss-results.json; real multiplayer pending |
| Thunder Titan, Molten King, Cosmic Devourer bosses | P3 | Planned | Not cancelled |
| Solo/co-op balance, fair contribution rewards, stuck/no-target/death/expiry handling | P1/P4 | Partial server implementation | Single-client deterministic checks only; real multiplayer pending |
| Eating/growth/mutation/UI/abilities/warnings/ambience/music/ultimate/victory audio | P1/P2 | Minimal audio architecture | Bundled sound cue; Studio muted; most audio assets absent |
| Master/music/effects volume controls, original/licensed sound references | P1/P2 | Boolean mute only | Separate mixers/sliders and asset review pending |
| Skins, auras, guardian skins, animations, bundles, customization, private servers | P3/P5 | Disabled cosmetic catalogue only | Product IDs 0; no payment flow; no pay-to-win or paid random rewards |
| Current Creator Rewards/monetization research, valid IDs before purchases | P0/P5 | Research recorded | TOOL_RESEARCH.md; no earnings promises, no publishing/purchases |
| Shared config/network/assets/UI/server/combat/persistence/analytics/economy separation | P1/P4 | Partial maintainable modules | Source mapping; combat separated in latest build; analytics/assets organization pending |
| Server authority: food/XP/currency/damage/unlocks/inventory/stages/rewards/purchases | P1/P4 | Implemented subset | Existing remotes validated; absent systems still require validation |
| Remote types/identifiers/range/rate limits/cooldowns/duplicate reward rejection | P1/P4 | Tested subset | Gameplay suite; expanded NaN/infinity/concurrency/receipt suite pending |
| DataStore retries/migrations/serialization/leases/shutdown/failed-load protection | P1/P4 | Adapter architecture; partial tests | ProfileStore.lua; live DataStore and concurrent sessions NOT TESTED |
| Studio-only dev panel: level/unlocks/teleport/boss/abilities/isolated reset | P1 | NOT IMPLEMENTED | Temporary tests are restricted to Studio but are not the requested panel |
| Mobile-friendly geometry/draw calls/textures/physics/replication/NPC work | P2/P4 | Initial metrics only | PERFORMANCE.md; no mobile hardware result |
| Pooling/streaming/spatial queries/distance detail/bounded effects | P2/P4 | Culling/bounds partial | Pooling and streaming/spatial system not finished |
| Actual screenshots after major phases; before/after 11-scene evidence set | P0–P4 | Ongoing partial evidence | evidence/ has spawn, Meadow, guardian and lighting comparison; ultimate absent |
| Unit/integration/journey/multiplayer/security/persistence/performance/regression suites | P1/P4 | Initial reusable Studio tests | Complete requested matrices pending; no fabricated pass |
| Gameplay malformed requests/cooldowns/death/transform/teleport/duplicate completion | P1/P4 | Tested subset | TEST_REPORT.md; untested cases retained in roadmap |
| Load/save timeouts/corruption/migration/concurrent sessions/disconnect/receipts | P4 | Mostly NOT TESTED | Failed-load guard tested; remaining fault injection required |
| Boss unreachable/stuck/target loss/all-dead/phase defeat/final-hit race/timeout | P1/P4 | Latest subset under tests | Boss suite plus real multi-client tests required |
| UI regression matrix: menus during combat/death/long strings/notifications/reduced motion | P2/P4 | Partial | TEST_REPORT.md; full matrix required |
| Stress counts: players/guardians/feed/transform/effects/boss/destruction/teleport/long sessions | P4 | NOT TESTED | No FPS, retention or multiplayer fabrication |
| Frame/CPU/GPU/memory/instances/physics/network/script/loading/leaks monitoring | P4 | Partial scene metrics | Background single-player capture only |
| Continuous implement/test/fix/retest/save; bug severities and eight quality gates | All | Active process | BUG_TRACKER.md; TEST_REPORT.md; never pass blocked gates |
| Subjective 14-category visual rubric, 8/10 minimum target | P2 | FAIL | VISUAL_REVIEW.md; weak icons/HUD/models explicitly recorded |
| Enjoyment/return motivation/clarity/experimentation/shareability feedback | P1/P4 | Internal hypotheses only | PLAYTEST_FEEDBACK.md; no external feedback yet |
| Market differentiation, food branching/co-op/guardians/cinematics/environmental interaction | All | Roadmap preserved | GAME_DESIGN.md; market research needs later refresh |
| Complete endgame/collection mastery/optional prestige | P3 | Planned | No trading requirement inferred; optional prestige after balance validation |
| Analytics/economy/accessibility/recovery/security/release hardening | P4 | Incomplete | Individual gates remain blocked/fail/not tested |
| Original game icon, accurate gameplay thumbnails, promo concepts and description | P5 | Planned | No artificial image may count as gameplay evidence |
| Dashboard instructions/maturity prep/monetization/private test/public launch checklist | P5 | Draft documents only | RELEASE_CHECKLIST.md; no public publishing authorized |
| Session evidence report, exact continuation, honest estimates, no false completion | All | Required at every checkpoint | AGENTS.md + reports; no deadline promised |

## M1 acceptance

### Dated status override — 2026-12-11

Seven original generated sculpted creature templates now replace the fallback geometric forms in live Play and mutation ViewportFrames; their one-piece nature leaves rigging/blink/limbs **incomplete**. An eighth generated mesh, SnackTree, is cloned 55 times across village and Meadow. The HUD now has portrait/XP, coins, objective, action buttons and seven illustrated navigation controls. Shop/Mutations/Collection/Pets/Quests/Travel/Settings open functional panels; Travel invokes a server-authoritative level gate and three-second cooldown. The full combat hotbar and full ability kit remain **NOT IMPLEMENTED**. Plaza planting/inlay is a partial environment upgrade; buildings and pickups remain weak. Gameplay 18/18 and map 4/4 current local Studio checks passed. Desktop clicks were exercised; actual mobile touch, multiplayer, live persistence, FPS and natural ten-minute play are **NOT TESTED**. M1 and the visual quality gate remain **FAIL**. This dated note supersedes older table rows that call the HUD text-only or creatures purely procedural.

Later same-day food pass: three starter pickup MeshParts (Apple, Battery, Pepper) are now server-built from saved original templates. Current gameplay regression is 19/19, including an assertion that all three trail foods are MeshParts; twelve other food definitions retain temporary procedural geometry. The food pass does not close M1 or the visual gate.


## Extensions 45–93: section register

Every clause in `references/user_briefs/commercial-extension.txt` and `references/user_briefs/production-pipeline.txt` remains required. This table is a section-level index; it does not replace those full specifications.

| Section | Requirement group | Phase | Current status |
|---|---|---|---|
| 45 | Reference research | P0/P2 | Sampled; see video notes |
| 46 | Project mission and commercial quality | All | Active; acceptance FAIL |
| 47 | Niche validation and competitor scan | P0/P4 | Initial public scan complete; no private metrics |
| 48 | Creature fantasy and player identity | P1/P2 | Partial; default avatar dominates |
| 49 | Signature food DNA and environmental interaction | P1/P3 | DNA tint/recipes partial; world reactions pending |
| 50 | Accessible loop and deeper progression | P1/P3 | Partial; natural journey untested |
| 51 | Authentic simulator UI system | P2 | FAIL; redesign required |
| 52 | Feeding, growth and combat game feel | P1/P2 | Partial; visual/feedback gate FAIL |
| 53 | Professional asset production | P2 | Original prototypes; finished assets pending |
| 54 | Persistent project knowledge | All | Index/repairs/art direction active |
| 55 | Controlled specialist collaboration | All | Selective research/tooling work completed; integration by lead |
| 56 | Retention and return reasons | P3/P4 | Design hypothesis; not validated |
| 57 | Analytics and experiments | P4 | Planned; no live event data |
| 58 | Gameplay thumbnail production | P5 | Planned; no fake screenshots |
| 59 | Gameplay trailer | P5 | Planned |
| 60 | Sustainable cosmetics-only monetization | P5 | Disabled; no product IDs or purchases |
| 61 | Evidence-based revenue modelling | P5 | Planned; no claims |
| 62 | Marketing and advertising | P5 | Planned; no spend |
| 63 | Avoid common AI game defects | All | Ongoing; current visual brief records rejection |
| 64 | Strict integration and regression | P1/P4 | Local suites partial; 16/16 latest gameplay |
| 65 | Continuous visual/gameplay improvement | All | Active; pass A incomplete |
| 66 | Priority and conflict resolution | All | M1 visual rescue prioritized |
| 67 | Immediate execution and handoff | All | Active |
| 68 | Additional technical video | P0 | Sampled; see new_references.md |
| 69 | Specialist discipline workflows | P0/P2 | Partial project skills; full pipeline pending |
| 70 | Fifteen reusable Codex skills | P0-P4 | Three initial skills; twelve pending |
| 71 | Known failures and regression memory | All | Registry active; incomplete coverage |
| 72 | Rojo-safe source architecture | P0/P4 | Mapping created; Rojo unavailable/unverified |
| 73 | Build, test, lint, format pipeline | P0/P4 | Project verifier works; lint/format tools unavailable |
| 74 | Pure game-rule modules and tests | P1/P4 | MutationDNA pure module; others pending |
| 75 | Central config and networking registry | P1/P4 | GameConfig partial; formal remote registry pending |
| 76 | Single-source UI production pipeline | P2 | Planned |
| 77 | Original dimensional icon production | P2 | Planned; icon score 1/10 |
| 78 | Detailed 3D asset pipeline | P2 | Planned; current models preliminary |
| 79 | Optional authorized cloud 3D generation | P2 | Not used; no account/credits spent |
| 80 | Mesh/texture budgets and optimization | P2/P4 | Targets planned; current measurements stale |
| 81 | Automated map engineering | P1/P4 | Four route checks pass; broader matrix pending |
| 82 | Environment craftsmanship | P2 | Pass A material/lighting partial; art gate FAIL |
| 83 | Reusable elemental VFX library | P2 | Planned |
| 84 | Animation production pipeline | P2 | Procedural idle only; full rigging pending |
| 85 | Reusable original/licensed audio | P2 | Architecture partial; assets pending |
| 86 | Official Studio MCP development | P0 | Connected, edited, played, captured, saved |
| 87 | Secure upload and credentials handling | All | No uploads/credentials used |
| 88 | Automated visual regression | P2/P4 | Named real screenshot set partial |
| 89 | Full integration verification | P4 | Local subset PASS; complete gate NOT TESTED |
| 90 | Maximum-quality repair loop | All | Ongoing; visual gate FAIL |
| 91 | Immediate execution order | All | M1 art prioritized |
| 92 | Hardware and cost restrictions | All | Observed: no paid spend; hardware test pending |
| 93 | Final acceptance criteria | All | FAIL / incomplete |

## Rejected visual implementation: rescue brief

The complete requirements in `references/user_briefs/visual-overhaul.txt` remain active. Lighting/composition pass A is **partial**: realistic lighting, sky, shadows, material variation and a fixed camera-blocking sign are saved and shown in `evidence/lighting-pass-a-play.jpg`. Passes B–F (creatures, environment, interface, animation/VFX and final integration) are **NOT PASSED**. Creature rigging, food modelling, camera and UI still require major work. `knowledge/Art_Direction.md` records the user's explicit rejection and the current standards.

## Latest M1 acceptance

M1 is **FAIL / INCOMPLETE**. Sunny Meadow, Pipseed and Thornheart now exist and passed local single-client checks, but the 10-minute journey, full combat kit, ultimate, visual quality, mobile performance, live persistence and multiplayer gates remain unmet. All P3–P5 items remain on the roadmap.
