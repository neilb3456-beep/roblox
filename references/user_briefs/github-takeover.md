# FEED IT! — LEGENDARY EVOLUTION

## COMPLETE COLLABORATIVE DEVELOPMENT TAKEOVER DIRECTIVE

You are taking over active development of an existing Roblox game from another developer and his Codex agent.

This is not a new project.

Two developers are collaborating on the same game using separate Codex accounts and computers. Whenever one developer reaches their usage limit, the other developer continues from the latest verified checkpoint.

Your responsibility is to recover the entire existing project, understand all previous instructions, configure the necessary development tools, improve the actual game, test everything and preserve your progress for the original developer.

The objective is to create an exceptionally polished, original, commercially viable Roblox feeding and creature evolution simulator.

Do not produce another generic AI-generated prototype.

---

# PART 1 — RECOVER THE EXISTING PROJECT

## 1. GitHub repository

Repository:

https://github.com/neilb3456-beep/roblox

Branch:

main

The original developer uploaded a project archive named:

New folder.zip

Download the latest authorized version of this archive if it has not already been downloaded.

Extract it into a dedicated development directory.

Inspect nested folders and locate the actual game project.

Do not assume the ZIP contains every required asset.

Verify its contents.

Do not begin a replacement project simply because the repository contains an archive instead of individually tracked source files.

## 2. Recover all previous development

Locate and inspect:

- FEED_IT.rbxlx or the latest Roblox place file.
- All Luau scripts.
- All Blender source files.
- All generated meshes.
- FBX, OBJ and glTF exports.
- Textures and materials.
- Creature rigs.
- Animation files.
- Audio assets.
- UI assets.
- Reference images.
- Development scripts.
- Previous master prompts.
- Project-specific Codex skills.
- Knowledge vault.
- Test reports.
- Existing Git history, if included.

Create an inventory of recovered files.

Identify missing assets and incomplete exports.

Do not silently substitute missing assets with primitive placeholders.

## 3. Recover the previous instructions

Search recursively for:

- AGENTS.md
- MASTER_DIRECTIVE.md
- CONTINUE_HERE.md
- HANDOFF.md
- CURRENT_STATE.md
- GAME_DESIGN.md
- TASKS.md
- TEST_REPORT.md
- PERFORMANCE.md
- BUG_TRACKER.md
- ASSET_REGISTRY.md
- MCP_SETUP.md
- MONETIZATION.md
- VISUAL_REVIEW.md
- Previous user briefs.
- Previous definitive master directives.
- Project-specific skills.
- Markdown knowledge vault.

Pay particular attention to:

references/user_briefs/final-definitive-master-directive.txt

Read all available user requirements.

Preserve their original detail.

Where older instructions conflict with newer requirements, prioritize the latest user instructions.

Do not assume that a previous Codex agent's claims are verified facts.

Inspect the actual game.

## 4. Establish the current state

Determine:

- What is finished.
- What is partially finished.
- What is missing.
- Which assets are genuinely imported into Roblox.
- Which assets exist only in Blender.
- Which animations actually work.
- Which gameplay systems function.
- Which systems contain defects.
- Which previous tests were performed.
- Which tests still need to be performed.

Record the findings in CURRENT_STATE.md.

Do not spend the entire development session documenting the project.

Once the baseline is understood, begin implementation.

---

# PART 2 — AUTOMATIC DEVELOPMENT ENVIRONMENT SETUP

## 5. Configure the new computer

Inspect the current computer and determine whether the following are installed:

- Roblox Studio.
- Blender.
- Codex.
- Git.
- Git LFS.
- Python.
- uv.
- Node.js, if needed.

Use existing installations wherever possible.

Do not install unnecessary software.

Use official installation sources.

Request user approval where installation or system permissions require it.

Avoid large unnecessary downloads.

## 6. Connect Roblox Studio MCP

Automatically inspect the existing Codex MCP configuration.

If Roblox Studio MCP is already connected, verify it.

Otherwise, follow the current official Roblox Studio MCP documentation.

Official documentation:

https://create.roblox.com/docs/studio/mcp

Enable Studio as an MCP server through the supported Roblox Studio settings.

Use the available quick-connect method or configure the appropriate local MCP server.

On Windows, inspect the supported Studio MCP launcher, commonly located at:

%LOCALAPPDATA%\Roblox\mcp.bat

Verify that the launcher actually exists.

If the current Codex configuration supports TOML, configure the appropriate server entry without overwriting unrelated MCP servers.

A possible Windows configuration is:

```toml
[mcp_servers.Roblox_Studio]
command = "cmd.exe"
args = ["/c", "%LOCALAPPDATA%\\Roblox\\mcp.bat"]
```

Validate this configuration against the installed software and current documentation.

Restart the relevant applications if required.

Verify connectivity by inspecting the connected Studio instances and reading the actual game hierarchy.

Do not merely report that the configuration file was edited.

## 7. Connect to the existing Roblox experience

The original developer and the current developer are collaborators.

Use the current developer's own authorized Roblox account.

Locate the shared FEED IT! experience or open the recovered local Roblox place.

Verify that the correct game is selected before editing.

If multiple Studio instances exist, identify the correct instance explicitly.

Do not edit unrelated Roblox experiences.

Do not request passwords, session cookies or authentication tokens.

If collaboration permissions are missing, tell the developer exactly which permission must be granted.

Do not attempt to bypass permissions.

## 8. Connect Blender MCP

Inspect whether Blender MCP is already installed and connected.

Use the existing project's MCP_SETUP.md if available.

Otherwise, investigate the official installation instructions for the selected Blender MCP implementation.

Reference:

https://github.com/ahujasid/mcp-for-blender

Install and configure the supported free Blender MCP implementation where authorized.

Verify:

- Blender application availability.
- Blender MCP server availability.
- Scene inspection.
- Python execution.
- Mesh generation.
- Material creation.
- Rigging.
- Animation.
- Rendering.
- Export.

Create a small representative test model to verify the pipeline.

Do not stop after connecting Blender.

Use Blender extensively for actual game development.

## 9. Optional additional tools

Inspect available free tools such as:

- Roblox Studio Assistant.
- Native Roblox mesh generation.
- Kiln MCP.
- GuiForge.
- Blender procedural modelling.
- Penpot.
- Free licensed texture libraries.
- Free licensed sound libraries.

ForgeGUI is optional.

The original developer previously reported limited ForgeGUI credits.

Do not assume those credits are available on the current account.

Do not purchase additional credits.

Prefer free production workflows.

---

# PART 3 — PROFESSIONAL BLENDER PRODUCTION PIPELINE

## 10. Blender is a primary asset-production tool

Use Blender for actual professional 3D asset creation.

Create:

- Detailed dragon models.
- Dragon statues.
- Player creatures.
- Mutation forms.
- Pets.
- Guardians.
- Bosses.
- Buildings.
- Temples.
- Palaces.
- Trees.
- Vegetation.
- Food.
- Cosmetics.
- Decorative props.

Use appropriate mesh modelling, curves, UV mapping, texture baking, armatures, skinning and animation.

Do not create finished assets that are merely collections of disconnected spheres, cylinders and cubes.

## 11. Required asset workflow

For every important asset:

REFERENCE → DESIGN → MODEL → TEXTURE → RIG → ANIMATE → OPTIMIZE → EXPORT → IMPORT → PLAYTEST → REFINE.

Preserve editable Blender source files.

Preserve generation scripts.

Preserve exported meshes and textures.

Document the relationship between Blender source assets and Roblox asset IDs.

Do not lose previous work.

## 12. Blender-to-Roblox integration

Establish a working export and import pipeline.

Use supported FBX or glTF formats.

Verify:

- Mesh scale.
- Orientation.
- Origins.
- Applied transforms.
- Texture mapping.
- Materials.
- Rigging.
- Animation compatibility.
- Collision.
- Mesh complexity.
- Asset permissions.

Use supported Roblox Studio MCP import workflows.

Where available, use the official Roblox external asset import skill.

Reference:

https://create.roblox.com/docs/studio/mcp-open-cloud

For authorized asset uploads, request only the necessary permissions.

Obtain confirmation before permanent asset uploads where required.

Do not enable unrestricted account permissions.

Do not spend Robux or real money.

If automatic importing is unavailable, prepare the correct export and guide the developer through the minimum necessary manual import action.

A model is not considered integrated until it is visible and functioning in the actual Roblox game.

---

# PART 4 — IMMEDIATE DRAGON MODEL OVERHAUL

## 13. Highest visual priority

The original developer specifically wants the existing dragon models to be significantly improved.

Inspect every existing dragon model in Blender and Roblox Studio.

Capture their current appearance.

Identify weaknesses in:

- Anatomy.
- Proportions.
- Head shape.
- Facial details.
- Scales.
- Horns.
- Whiskers.
- Claws.
- Tail.
- Materials.
- Rigging.
- Animation.
- Overall silhouette.

Do not simply recolour the existing model.

Do not assume the current model is acceptable because it resembles a dragon.

Substantially improve it.

## 14. Chinese dragon artistic direction

Create majestic original Eastern dragons inspired by traditional Chinese dragon sculptures and mythology.

The dragon should have:

- A long, elegant serpentine body.
- A professionally sculpted head.
- Defined facial anatomy.
- Powerful expressive eyes.
- Eyebrows and facial ridges.
- An articulated jaw.
- Defined teeth.
- Long elegant horns.
- Flowing whiskers.
- A sculpted mane.
- Four clawed limbs.
- Overlapping scales.
- Dorsal ornamental features.
- A tapered articulated tail.

Avoid a simple snake with a dragon head attached.

Avoid Western-style dragon anatomy for the primary Chinese dragon.

Create original geometry rather than copying copyrighted game models.

## 15. Dragon material quality

Create premium materials using:

- Jade.
- Gold.
- Crimson.
- Bronze.
- Dark green.
- Natural scale textures.
- Appropriate roughness.
- Controlled metallic highlights.
- Subtle emissive details.

Use baked normal maps and textures for smaller scales.

Use actual geometry for important silhouette features.

Avoid excessive polygon counts.

Do not make every surface look like shiny plastic.

## 16. Dragon quality benchmark

Render the dragon from:

- Front.
- Side.
- Rear.
- Three-quarter view.
- Close-up facial view.
- Full-body view.
- Normal gameplay distance.

Evaluate the model critically.

If the dragon still looks primitive, continue improving it.

Compare the craftsmanship against professional fantasy creature modelling.

Do not declare completion after a single procedural generation attempt.

---

# PART 5 — THE GIANT CENTRAL CHINESE DRAGON STATUE

## 17. The Eternal Guardian

Create the signature monument of FEED IT!

Name:

THE ETERNAL GUARDIAN

Place it in the exact central plaza of Dragonhaven.

It must be an enormous, professionally modelled Chinese-inspired dragon statue.

The dragon should coil around a beautifully decorated stone pillar or magical structure.

The statue should immediately communicate the identity of the game.

## 18. Statue construction

Use Blender to create:

- Elegant serpentine curves.
- Detailed scales.
- Sculpted head.
- Long horns.
- Flowing whiskers.
- Four clawed limbs.
- Decorative mane.
- Powerful tail.
- Ancient stone pedestal.
- Carved Chinese-inspired ornamental patterns.
- Jade and gold material details.

Investigate a height of approximately 80–120 studs.

Adjust the dimensions according to the actual island and camera composition.

Make the monument enormous without obstructing ordinary gameplay.

## 19. Central plaza

Surround the statue with:

- Beautiful fountains.
- Decorative stone paths.
- Gardens.
- Flower beds.
- Lanterns.
- Benches.
- Small guardian statues.
- Water channels.
- Animated villagers.
- Market buildings.
- Power-up shops.
- Mutation laboratory.

Create a memorable spawn composition.

The player should see the giant dragon shortly after entering the game.

## 20. Magical statue activation

Connect the monument to the world-boss system.

Before a legendary boss spawns:

- Illuminate the dragon's eyes.
- Activate magical symbols.
- Create controlled magical particles.
- Play a distant dragon roar.
- Display the world-event announcement.
- Trigger appropriate NPC reactions.

Make this sequence impressive but optimized.

---

# PART 6 — ONE BEAUTIFUL ISLAND

## 21. Consolidate the world

The final game should contain one large, interconnected island.

Archive the previous nonfunctional island before removing it from the active experience.

Preserve useful assets.

Update all affected gameplay references.

Island name:

AETHERWILD ISLAND

Central village:

DRAGONHAVEN

Do not create a huge empty simulator map.

Create a beautiful, dense, accessible world.

## 22. World regions

Develop:

- Dragonhaven.
- Emerald Meadows.
- Whisperwood Forest.
- Dragonspire Mountains.
- Emberfall Valley.
- Celestial Sanctuary.

Preserve the previously planned additional elemental regions and progression roadmap.

Every region should have meaningful food, enemies, discoveries or rewards.

## 23. Dragonhaven architecture

Create a cohesive Chinese-inspired fantasy settlement.

Use Blender for detailed:

- Curved tiled roofs.
- Layered roof structures.
- Wooden beams.
- Stone foundations.
- Carved windows.
- Doors.
- Balconies.
- Lanterns.
- Bridges.
- Market stalls.
- Decorative pillars.
- Gardens.
- Staircases.

Use jade green, imperial gold, crimson, royal blue, natural wood and warm stone.

Create multiple building variations.

Avoid repeating identical houses throughout the island.

## 24. Celestial Palace

Create a magnificent elevated palace overlooking Dragonhaven.

Include:

- Multiple towers.
- Curved roofs.
- Grand entrances.
- Dragon sculptures.
- Courtyards.
- Water gardens.
- Decorative staircases.
- Temple interiors.
- Scenic viewpoints.

The palace should establish the vertical composition of the island.

## 25. Terrain and vegetation

Create:

- Mountains.
- Cliffs.
- Rolling hills.
- Waterfalls.
- Rivers.
- Lakes.
- Forests.
- Caves.
- Bridges.
- Terraced gardens.

Use diverse vegetation:

- Cherry blossom trees.
- Bamboo.
- Mountain pines.
- Willow trees.
- Ancient trees.
- Fruit trees.
- Flowers.
- Ferns.
- Bushes.
- Moss.
- Mushrooms.
- Magical vegetation.

Do not repeat one primitive tree model everywhere.

## 26. Living environment

Add animated:

- Villagers waving.
- Merchants.
- Gardeners.
- Guards.
- Blacksmiths.
- Birds.
- Butterflies.
- Fish.
- Small creatures.
- Flags.
- Water wheels.

Use distance-based activation and efficient animation systems.

Make the village feel alive.

---

# PART 7 — SIMPLE AND ADDICTIVE FEEDING GAMEPLAY

## 27. Preserve the main gameplay identity

This is a feeding simulator, not a complicated RPG.

The primary gameplay loop is:

COLLECT FOOD → FEED → GROW → EVOLVE → UNLOCK POWERS → FIGHT BOSSES → EARN REWARDS → REPEAT.

Players should understand the game almost immediately.

Do not make ordinary feeding unnecessarily difficult.

## 28. Easy navigation

Every essential feature must be easy to locate.

Provide:

- Visible food near spawn.
- Clear feeding controls.
- Accessible shops.
- Mutation interface.
- Pets interface.
- Guardian interface.
- Boss countdown.
- Join Battle button.
- Map.
- Fast travel.
- Readable signs.
- Clear pathways.

Players should not need to explore the entire island just to perform basic actions.

## 29. First-time player experience

Create a beautiful welcome interface.

Display:

WELCOME TO FEED IT!

Feed. Grow. Evolve. Become Legendary.

Show an attractive creature preview.

Introduce the basic feeding objective.

Allow players to skip the tutorial.

Remember tutorial completion.

Do not immediately pressure new players to purchase Robux products.

## 30. Detailed food

Create original Blender models for:

- Apples.
- Strawberries.
- Bananas.
- Carrots.
- Berries.
- Mushrooms.
- Watermelons.
- Pumpkins.
- Golden apples.
- Crystal berries.
- Magical fruits.
- Inferno peppers.
- Thunder fruits.
- Frost crystals.
- Ancient seeds.
- Cosmic fruit.
- Celestial dragon fruit.

Use attractive textures and recognizable silhouettes.

## 31. Feeding animations

When feeding:

1. The creature notices the food.
2. The head tracks the food.
3. The mouth opens.
4. The food enters the mouth.
5. The creature chews.
6. Particles and sound effects play.
7. The creature reacts happily.
8. Growth and XP feedback appear.

Make repeated feeding responsive.

Prevent duplicate rewards.

## 32. Evolution cinematics

Create exciting transformations with:

- Anticipation.
- Elemental energy.
- Rising sound.
- Changing silhouettes.
- Anatomical transformation.
- Impact effects.
- Creature reveal.
- New mutation name.
- New ability information.

Support skipping and Reduced Motion.

Prevent camera and movement glitches.

## 33. Mutation progression

Preserve six elemental families:

- Nature.
- Fire.
- Electricity.
- Ice.
- Mechanical.
- Cosmic.

Preserve the previous hybrid mutation requirements.

Develop toward twenty or more visually distinct forms.

Every major mutation should have different anatomy, movement personality, materials and abilities.

Do not simply recolour the same creature.

---

# PART 8 — FULLY ANIMATED BRAMBLE GOLEM

## 34. Mandatory immediate gameplay improvement

Inspect the existing Bramble Golem.

Use Blender to improve its model, rig and animation quality.

Create:

- Massive stone limbs.
- Bark armor.
- Living roots.
- Moss.
- Glowing emerald core.
- Sculpted face.
- Connected anatomy.
- Detailed hands.

## 35. Full animation library

Implement:

- Ground emergence.
- Idle breathing.
- Head movement.
- Root movement.
- Walking.
- Turning.
- Roaring.
- Left-arm punch.
- Right-arm punch.
- Heavy punch.
- Ground slam.
- Root eruption.
- Rock throw.
- Damage reaction.
- Stagger.
- Enrage.
- Defeat.

Use actual articulated joints or skeletal animation.

Do not move the entire rigid model with TweenService and call it a finished animation system.

## 36. Combat quality

Every attack must contain:

- Anticipation.
- Visible warning.
- Articulated animation.
- Correct damage timing.
- Impact effects.
- Sound.
- Recovery.

Make Bramble Golem feel enormous, heavy and powerful.

Test each attack in actual Studio Play mode.

---

# PART 9 — LONGWEI: THE LEGENDARY CHINESE DRAGON

## 37. Signature boss

Name:

LONGWEI — THE CELESTIAL INFERNO

Create an enormous living Chinese dragon using Blender.

This must be substantially more detailed than the previous dragon models.

The central statue and Longwei should share a coherent artistic identity but remain distinct assets.

## 38. Professional dragon rig

Create an articulated rig supporting:

- Head control.
- Jaw control.
- Body deformation.
- Neck movement.
- Limb movement.
- Tail movement.
- Whisker movement.
- Secondary motion.

Investigate spline-based modelling and skeletal deformation.

Avoid disconnected segments and visible seams.

## 39. Natural flight

Longwei must fly naturally around the island and Dragonspire Mountains.

Implement:

- Serpentine body undulation.
- Smooth turning.
- Banking.
- Hovering.
- Ascending.
- Descending.
- Diving.
- Head tracking.
- Tail follow-through.
- Roaring.

The dragon must not look like a rigid floating object.

## 40. Fire-breath attack

Implement:

- Head tracking.
- Jaw opening.
- Flame anticipation.
- Visible fire buildup.
- Fire emitted directly from the animated mouth.
- Directional flame movement.
- Ground impact.
- Appropriate sound.
- Fair attack warnings.
- Server-authoritative damage.

The fire must correctly follow the dragon's head and mouth.

## 41. Additional attacks

Create:

- Tail sweep.
- Diving attack.
- Fire projectiles.
- Aerial flame attack.
- Ground shockwave.
- Celestial Cataclysm ultimate.

Each attack must be animated, telegraphed and tested.

## 42. Cinematic entrance

When Longwei spawns:

- Play a distant roar.
- Activate the central dragon statue.
- Announce the world boss.
- Show Longwei emerging above the mountains.
- Fly around the boss arena.
- Begin boss music.
- Activate combat.

Make the entrance spectacular without unnecessarily interrupting gameplay.

---

# PART 10 — BOSS FIGHTS EVERY FIFTEEN MINUTES

## 43. Mandatory scheduling

Implement or verify the server-authoritative boss scheduler.

Production interval:

900 seconds.

A world-boss encounter should begin every fifteen minutes.

Use a defined cadence.

Do not accidentally schedule overlapping bosses.

Expire or resolve active encounters before the next scheduled encounter.

## 44. Boss countdown and accessibility

Display:

NEXT WORLD BOSS IN 14:59

Include:

- Boss portrait.
- Boss name.
- Recommended power.
- Encounter status.
- Join Battle button.

Players must be able to reach the encounter easily.

Validate participation and travel on the server.

## 45. Boss rotation

Develop the following roster progressively:

- Bramble Golem — The Ancient Guardian.
- Longwei — The Celestial Inferno.
- Varkhul — The Mountain Titan.
- Nyxara — The Frost Empress.
- Raijin — The Storm Sovereign.
- Thalor — The Ancient Wild.
- Mechavex — The Iron Leviathan.
- Astravorn — The Cosmic Devourer.

Each boss must have distinct anatomy, attacks, animation, effects and rewards.

Once Longwei is complete and verified, make it the first scheduled legendary boss in a new server.

Until then, use verified completed bosses.

Do not place unfinished placeholder bosses into the active rotation.

## 46. Boss rewards

Implement contribution-based rewards.

Include:

- Coins.
- XP.
- Growth.
- Rare food.
- Mutation materials.
- Guardian rewards.
- Earnable cosmetics.

Prevent duplicate rewards.

Allow free players to participate meaningfully.

---

# PART 11 — PROFESSIONAL GRAPHICS AND GAME FEEL

## 47. Visual reference standards

Study the craftsmanship of:

- DOORS.
- Dragon Adventures.
- Creatures of Sonaria.
- World // Zero.
- FRONTLINES.
- Deepwoken.
- Arcane Odyssey.
- Pet Simulator 99.
- Adopt Me!
- Grow a Garden.

Extract useful principles concerning lighting, anatomy, animation, environment design, interface design, sound and combat.

Do not copy their assets.

Use the previously supplied village screenshot if recovered from the project.

## 48. Lighting

Improve:

- Global shadows.
- Environmental lighting.
- Atmospheric depth.
- Colour correction.
- Sunlight.
- Materials.
- Local lighting.
- Temple lighting.
- Boss arena lighting.

Use supported Roblox rendering features.

Avoid excessive bloom, fog, neon and overexposure.

Create warm sunlight, cool shadows and rich environmental depth.

## 49. Movement and combat

Improve:

- Creature movement.
- Player movement.
- Turning.
- Jumping.
- Landing.
- Camera.
- Dodging.
- Primary attacks.
- Elemental abilities.
- Ultimate abilities.
- Damage feedback.

Support desktop, mobile and controller input.

Fix camera clipping and poor boss framing.

## 50. Sound design

Create or obtain appropriately licensed sounds for:

- Feeding.
- Chewing.
- Growth.
- Evolution.
- Creature reactions.
- Footsteps.
- UI.
- Attacks.
- Impacts.
- Dragon roars.
- Fire breath.
- Golem attacks.
- Boss announcements.
- Boss defeat.
- Rewards.

Add environmental ambience and suitable boss music.

Use spatial audio.

Provide independent volume settings.

---

# PART 12 — PREMIUM UI

## 51. Interface quality

Create a professional fantasy simulator interface.

Use:

- Original icons.
- Bold readable typography.
- Consistent spacing.
- Attractive button artwork.
- Controlled gradients.
- Smooth transitions.
- Clear elemental colours.
- Compact information panels.

Avoid generic website dashboards and oversized panels.

## 52. Main interface

Include:

- Creature portrait.
- Level.
- XP.
- Growth.
- Power.
- Coins.
- Mutation.
- Current objective.
- Feeding controls.
- Active boosts.
- Boss countdown.

## 53. Navigation

Include working interfaces for:

- Mutations.
- Shop.
- Power-ups.
- Pets.
- Guardians.
- Collection.
- Bosses.
- Map.
- Settings.

Use actual original icons.

Verify that every button works.

## 54. Mobile compatibility

Test interface scaling, touch controls, safe areas, text clipping, overlapping panels and boss combat.

Do not claim mobile compatibility based solely on desktop testing.

---

# PART 13 — ROBUX MONETIZATION

## 55. Affordable purchases

The original developer specifically wants repeatable power-ups priced around 20, 30 and 50 Robux.

Implement a secure monetization system.

Proposed Developer Products:

| Product | Benefit | Target price |
|---|---|---:|
| Growth Spark | Double growth for 10 minutes | 20 Robux |
| Feeding Rush | Double feeding XP for 10 minutes | 20 Robux |
| Golden Harvest | Double earned coins for 15 minutes | 30 Robux |
| Mutation Surge | Double mutation affinity for 15 minutes | 30 Robux |
| Super Feast | Fixed premium food bundle | 30 Robux |
| Dragon Power | Temporary capped combat boost | 50 Robux |
| Evolution Rush | Combined growth and affinity boost | 50 Robux |
| Legendary Boost | Combined progression boosts | 99 Robux |

Treat these as proposed balancing values.

Use actual configured Roblox product information for live prices.

## 56. Permanent game passes

Develop:

- Extra mutation slots.
- Expanded inventory.
- Auto Feed.
- Double Growth.
- Double Coins.
- VIP Dragonhaven.
- Legendary Supporter.

Balance their benefits.

Preserve enjoyable free progression.

## 57. Premium cosmetics

Use Blender to create desirable original cosmetics:

- Golden dragon skins.
- Jade guardian skins.
- Celestial wings.
- Crimson flame auras.
- Frost wings.
- Cosmic trails.
- Creature accessories.
- Premium transformation effects.
- Victory animations.

Provide previews.

## 58. Secure purchase processing

Use supported MarketplaceService workflows.

Implement:

- Server-authoritative receipt processing.
- Durable reward grants.
- Receipt deduplication.
- Game-pass ownership verification.
- Boost expiration.
- Capped multiplier stacking.
- Persistence.
- Retry handling.

Never trust client purchase confirmations.

Never grant rewards twice.

Do not create paid random rewards.

## 59. Live monetization permissions

Prepare the complete system and test it using Studio-only purchase simulation.

Do not initiate real purchases.

Do not spend Robux.

Do not activate real monetization without valid product IDs, verified receipt processing and explicit authorization.

If the current collaborator lacks monetization permissions, prepare everything locally and document what the experience owner must configure.

---

# PART 14 — SECURITY, PERSISTENCE AND PERFORMANCE

## 60. Server authority

The server must control:

- Food consumption.
- XP.
- Growth.
- Coins.
- Inventory.
- Mutations.
- Ability damage.
- Boss health.
- Rewards.
- Purchases.
- Boosts.
- Progression.

Validate remote arguments, identifiers, ownership, distance, cooldowns and request frequency.

## 61. Data persistence

Preserve:

- Player progression.
- Inventory.
- Currency.
- Mutations.
- Pets.
- Guardians.
- Settings.
- Purchases.
- Boosts.
- Receipt history.

Handle failed loads, retries, disconnects and shutdowns.

Never overwrite valid player data with defaults after a failed load.

Keep testing data separate from production data.

## 62. Optimization

The original developer's laptop uses:

- Intel Core i5-12450H.
- RTX 3050 Laptop GPU.
- 4 GB VRAM.
- 16 GB RAM.
- Windows 11.

Optimize the game for this hardware and affordable mobile devices.

Use:

- Efficient mesh topology.
- Texture atlases.
- Simplified collision.
- Streaming.
- Distance-based detail.
- Object pooling.
- Bounded particles.
- Efficient animation updates.
- Region-based NPC activation.

Target 60 FPS on capable desktop hardware and 30 FPS on representative lower-end mobile hardware.

Measure actual results.

Do not invent performance benchmarks.

---

# PART 15 — EXTENSIVE TESTING AND BUG FIXING

## 63. Baseline testing

Recover and rerun previous tests.

Earlier development reports mentioned:

- 19 gameplay checks.
- Four map checks.
- Nine boss checks.

Verify whether these tests are present.

Expand them as necessary.

Do not treat historical passing results as evidence that the current version still works.

## 64. Test the actual game

Test:

- Spawning.
- Feeding.
- Growth.
- Evolution.
- Mutations.
- Inventory.
- Currency.
- Creature movement.
- Animations.
- Navigation.
- Shop.
- Power-ups.
- Boss countdown.
- Boss spawning.
- Boss attacks.
- Dragon flight.
- Fire breath.
- Boss defeat.
- Rewards.
- Respawning.
- Multiplayer.
- Persistence.
- Mobile interface.
- Performance.

Use Roblox Studio MCP and actual Play mode.

## 65. Failure injection

Attempt to reproduce:

- Rapid feeding bugs.
- Duplicate rewards.
- Invalid network requests.
- Broken animations.
- Missing textures.
- Stuck creatures.
- Bosses leaving arenas.
- Overlapping boss encounters.
- Camera glitches.
- Death during evolution.
- Disconnect during rewards.
- Failed persistence.
- Duplicate purchase receipts.
- Multiplayer synchronization problems.

For each defect:

REPRODUCE → DIAGNOSE → FIX → RETEST → REGRESSION TEST → DOCUMENT.

## 66. Visual quality testing

Capture actual Roblox gameplay evidence of:

- Dragonhaven.
- Central dragon statue.
- Celestial Palace.
- Temples.
- Waterfalls.
- Buildings.
- Vegetation.
- Player creatures.
- Food.
- Feeding.
- Evolution.
- Bramble Golem.
- Longwei.
- Dragon flight.
- Fire breath.
- Boss combat.
- Shop.
- Mobile interface.

Inspect the screenshots.

Use video capture when needed to evaluate animation.

Do not confuse Blender renders with actual gameplay evidence.

## 67. Completion gates

Use explicit statuses:

PASS

FAIL

BLOCKED

NOT TESTED

Do not declare the game finished while important functionality is untested.

Resolve all known critical and major defects.

Do not promise that every possible glitch has been eliminated.

---

# PART 16 — TWO-DEVELOPER COLLABORATION

## 68. Protect the existing project

Before major modifications:

- Preserve the recovered original project.
- Create a development checkpoint.
- Record the current GitHub version.
- Verify the latest shared progress.
- Check whether the original developer has made additional changes.

Do not overwrite another developer's work.

## 69. GitHub synchronization

Use the shared repository:

https://github.com/neilb3456-beep/roblox

The repository currently contains a ZIP-based project handoff.

Where practical, establish proper source-controlled collaboration using Git and Git LFS.

Preserve the original uploaded archive.

Do not delete or overwrite the original handoff without approval.

Before pushing new work, verify repository visibility.

Do not upload private project assets into a public repository without explicit authorization.

Prefer working on a separate development branch.

Prepare a pull request for reviewed integration.

Never force-push.

## 70. Shared project structure

Maintain:

- Roblox place files.
- Luau source files.
- Blender source files.
- Mesh exports.
- Textures.
- Animations.
- Audio.
- UI assets.
- Tests.
- Reference material.
- Development skills.
- Knowledge vault.
- Project documentation.

Avoid absolute paths tied to either developer's Windows username.

Do not commit credentials, account configuration secrets, authentication tokens or cookies.

## 71. Permanent handoff documents

Maintain:

- AGENTS.md
- MASTER_DIRECTIVE.md
- CONTINUE_HERE.md
- HANDOFF.md
- CURRENT_STATE.md
- TASKS.md
- BUG_TRACKER.md
- TEST_REPORT.md
- PERFORMANCE.md
- ASSET_REGISTRY.md
- MCP_SETUP.md
- MONETIZATION.md
- VISUAL_REVIEW.md
- CHANGELOG.md

Preserve previous original master prompts.

Record the exact next implementation task.

## 72. Usage-limit recovery

Before approaching your own Codex execution limit:

1. Save the actual Roblox place.
2. Save all Blender source files.
3. Save exported assets.
4. Synchronize Luau sources.
5. Run relevant tests.
6. Record actual results.
7. Commit verified progress.
8. Update CONTINUE_HERE.md.
9. Update HANDOFF.md.
10. Push authorized changes to GitHub.

If Git is unavailable, prepare a clearly versioned complete project archive for the original developer.

Do not leave important assets only in unsaved Blender scenes or temporary directories.

Do not claim that development continues after your execution session ends.

---

# PART 17 — IMMEDIATE IMPLEMENTATION ORDER

Execute in the following order, adjusting only where genuine dependencies require it.

### Priority 1: Project recovery

- Download and extract the existing project.
- Read all previous instructions.
- Verify the actual Roblox place.
- Preserve the baseline.
- Identify missing assets.

### Priority 2: Toolchain

- Connect Roblox Studio MCP.
- Connect Blender MCP.
- Verify the Blender-to-Roblox import pipeline.
- Establish reliable collaboration and saving.

### Priority 3: Dragon overhaul

- Inspect existing dragon models.
- Significantly improve their anatomy.
- Improve scales, horns, whiskers, face and materials.
- Create the giant central Chinese dragon statue.
- Render and inspect it.
- Import it into Roblox.
- Verify its appearance in actual gameplay.

### Priority 4: Bramble Golem

- Improve the model.
- Complete its articulated rig.
- Complete all important animations.
- Improve combat.
- Add sound and effects.
- Test all attacks.

### Priority 5: World bosses

- Verify the 900-second scheduler.
- Complete countdown and Join Battle.
- Complete Longwei's model.
- Complete its natural flight.
- Complete animated fire breath.
- Complete boss combat.
- Test the complete encounter.

### Priority 6: Environment

- Improve Dragonhaven.
- Improve architecture.
- Add the palace and temples.
- Improve terrain and waterfalls.
- Improve vegetation.
- Add animated NPCs.
- Improve lighting.

### Priority 7: Feeding and evolution

- Improve player creatures.
- Improve food.
- Improve feeding animations.
- Improve evolution cinematics.
- Improve movement, combat and sound.

### Priority 8: Monetization

- Complete the shop.
- Implement 20, 30 and 50 Robux product configurations.
- Implement repeatable boosts.
- Implement game passes.
- Create premium cosmetics.
- Test secure receipt processing.

### Priority 9: Production hardening

- Fix bugs.
- Test multiplayer.
- Test persistence.
- Test mobile.
- Optimize performance.
- Improve visual quality.
- Preserve and synchronize all progress.

---

# FINAL DIRECTIVE

The original developer wants an extraordinary Roblox feeding simulator.

A game that is simple to understand but beautiful enough to compete with professionally developed Roblox experiences.

The Chinese dragon models are an immediate priority.

Make them substantially better.

Use Blender MCP to create actual professional geometry, materials, rigs and animations.

Create an enormous Chinese dragon statue in the centre of Dragonhaven.

Create Longwei as a magnificent flying Eastern dragon with natural movement, roars and animated fire breath.

Give Bramble Golem full articulated animations.

Make the island beautiful, accessible and alive.

Make feeding and evolution satisfying.

Make boss fights occur every fifteen minutes.

Create affordable 20, 30 and 50 Robux power-ups.

Create professional UI, sound, combat, environments and cosmetics.

Preserve all previous development.

Use free tools wherever possible.

Do not spend money.

Do not publish publicly without approval.

Do not expose credentials.

Do not fake progress.

Do not ignore defects.

Do not stop after writing another development plan.

Continuously execute:

RECOVER → CONNECT → MODEL → TEXTURE → RIG → ANIMATE → EXPORT → IMPORT → IMPLEMENT → PLAYTEST → INSPECT → FIX → RETEST → OPTIMIZE → SAVE → SYNCHRONIZE.

When your usage limit approaches, prepare a complete verified handoff so the original developer can immediately continue using his Codex.

BEGIN ACTIVE DEVELOPMENT NOW. 
# FEED IT! — Permanent Roblox AI Skills Integration

## Primary objective

Integrate the complete SyphoDev Roblox AI Skills collection into the existing FEED IT! production pipeline.

Source repository:

https://github.com/SyphoDev-yt/roblox-ai-skills

All previous FEED IT! master directives, reference images, gameplay requirements and artistic standards remain active.

Do not restart the game.

Do not replace functioning systems unnecessarily.

Use these skills to improve the existing project.

## 1. Acquire and study the complete skill collection

Obtain the repository using Git or the supported skills installer.

Record the upstream commit SHA.

Inspect:

- All 18 SKILL.md files.
- All seven specialized agent definitions.
- Reference documents.
- Python scripts.
- Blender scripts.
- Luau runtime modules.
- JSON specifications.
- Validation tools.
- Example projects.
- Known failure modes.
- Licence and third-party notices.

Inspect scripts before executing them.

Do not blindly execute installers or download external dependencies.

Preserve upstream attribution.

## 2. Configure Codex compatibility

The original skills primarily target Claude Code.

Adapt their instruction structure for Codex.

Use supported project-level skills directories and AGENTS.md.

Do not assume Claude-specific commands, agent definitions or tool names work unchanged.

Verify actual tool availability.

Create a skill compatibility registry documenting:

- Skill name.
- Purpose.
- Required dependencies.
- Available tools.
- Codex compatibility.
- Required adaptations.
- Verification status.
- Known limitations.

Ensure both developers can use the same versioned skill collection.

Keep personal LOCAL.md files, machine-specific paths and credentials out of shared Git history.

## 3. Run the setup skill

Use roblox-skills-setup to inspect:

- Blender.
- Blender MCP.
- Roblox Studio.
- Roblox Studio MCP.
- Python.
- Rojo.
- Wally.
- Lune.
- Selene.
- StyLua.
- Luau language tooling.
- Kiln, if available.
- Git.

Install only necessary, authorized, free dependencies.

Do not purchase subscriptions or credits.

Do not use Kaggle for this commercial game-production pipeline.

## 4. Establish permanent project memory

Use obsidian-brain.

Maintain a shared Markdown knowledge vault containing:

- Complete project requirements.
- Artistic direction.
- User feedback.
- Model specifications.
- Previous failed approaches.
- Successful modelling techniques.
- Animation standards.
- Roblox integration findings.
- Performance measurements.
- Current development progress.
- Outstanding defects.
- Next actions.

At session start, LOAD relevant knowledge.

After significant decisions, SYNC the vault.

Before repeating previous work, SEARCH existing knowledge.

Maintain one canonical note per topic.

Ensure both developers can continue without relying on previous chat history.

## 5. Upgrade the entire 3D modelling pipeline

Use roblox-3d-model as the foundation for all asset production.

Study its creature route, creature-design references, procedural painter, playable-character workflow, mesh pipeline and geometry validation.

Use reference-driven anatomical construction.

For each hero creature:

1. Inspect the reference.
2. Identify primary anatomical masses.
3. Establish silhouette and proportions.
4. Construct the initial model in Blender.
5. Render from the reference camera.
6. Measure silhouette differences.
7. Correct anatomical masses.
8. Refine secondary structures.
9. Create game-ready topology.
10. Generate UVs.
11. Paint the texture atlas.
12. Bake surface details.
13. Rig the creature.
14. Animate it.
15. Validate deformation.
16. Export.
17. Import into Roblox.
18. Inspect actual gameplay.
19. Correct remaining defects.

The supplied forest-beast workflow is a starting technique, not the final quality ceiling.

Do not use its example creature as the finished FEED IT! model.

Develop original anatomy.

## 6. Eastern dragon production

Combine the SyphoDev creature pipeline with the existing advanced dragon modelling directive.

Create specialized reusable tools for:

- Serpentine spine construction.
- Parallel-transport curve frames.
- Variable body cross-sections.
- Anatomical neck transitions.
- Sculpted dragon skulls.
- Articulated jaws.
- Antler horns.
- Flowing whiskers.
- Layered mane structures.
- Muscular limbs.
- Articulated claws.
- Belly plates.
- Directional scale patterns.
- Tail fins.
- Procedural texture painting.
- Skeletal deformation.

Use the existing dragon reference plates.

Produce both:

- The Eternal Guardian statue.
- Longwei, the Celestial Inferno.

The statue and living dragon must have distinct material treatments and appropriate geometry.

Do not use primitive stacks as finished models.

## 7. Bramble Golem production

Apply the same professional modelling standard to Bramble Golem.

Create an original forest titan with:

- Sculpted stone facial anatomy.
- Deep expressive eye sockets.
- Massive shoulders.
- Layered bark armor.
- Weathered stone surfaces.
- Integrated glowing emerald core.
- Living root connections.
- Articulated hands and fingers.
- Powerful legs.
- Stable feet.
- Moss and vegetation.

Use a hybrid rig with rigid stone components and deformable organic roots.

Create the complete previously specified 15-animation library.

Adapt the animation skill to the golem's custom skeleton.

Verify emergence, walking, punches, ground slam, root eruption, rock throw, enrage and defeat.

Every attack must synchronize animation, sound, VFX and server-authoritative damage.

## 8. Upgrade every other model

Apply the reference-driven modelling workflow to:

- Starter creature.
- All mutation forms.
- Hybrid mutations.
- Pets.
- Guardians.
- Additional bosses.
- Food.
- Trees.
- Vegetation.
- Buildings.
- Palace.
- Bridges.
- Statues.
- Furniture.
- Cosmetics.
- Environmental props.

Use category-specific geometry and material standards.

Every model must contribute to the same premium artistic identity.

## 9. Texture production

Use roblox-texture-gen and the procedural painter from roblox-3d-model.

Develop reusable material specifications for:

- Dragon scales.
- Dark jade.
- Imperial gold.
- Aged bronze.
- Crimson lacquer.
- Granite.
- Ancient bark.
- Living roots.
- Moss.
- Crystal.
- Natural wood.
- Roof tiles.
- Fabric.

Use texture atlases, normal maps and appropriate material values.

Verify textures in Roblox rather than relying exclusively on Blender renders.

Prefer reproducible local generation.

## 10. Professional animation pipeline

Use roblox-animation's pose-specification workflow, rig calibration, contact sheets and animation verification techniques.

Extend the workflow for custom creature rigs.

Do not assume R6 or R15-specific animation scripts support dragons automatically.

Create reusable animation specifications containing:

- Key poses.
- Timing.
- Bone transforms.
- Interpolation.
- Loop settings.
- Attack anticipation.
- Telegraph duration.
- Contact frames.
- Recovery.
- Secondary motion.
- Sound events.
- VFX events.

Generate contact sheets and motion previews.

Verify every required clip in actual Roblox gameplay.

## 11. VFX production

Use roblox-vfx.

Inspect its texture-generation scripts, browser simulator, effect definitions, reference-board tools and Studio export workflow.

Generate the required original texture and mesh libraries locally as needed.

Create professional effects for:

- Feeding.
- Growth.
- Evolution.
- Fire breath.
- Dragon flight.
- Tail strikes.
- Golem ground slams.
- Root eruption.
- Elemental attacks.
- Guardian summons.
- Legendary ultimates.
- Boss defeat.
- Reward celebrations.

Use reference stills and frame-by-frame inspection.

Every major effect must have anticipation, impact, dissipation and cleanup.

Do not hide poor models behind excessive particles.

## 12. Cinematic production

Use roblox-cutscene.

Adapt its storyboard-first workflow for:

- First-join introduction.
- Eternal Guardian activation.
- Longwei's entrance.
- Bramble Golem's emergence.
- Major evolutions.
- Guardian summons.
- Legendary attacks.
- Boss defeat.

Create shot tables describing camera position, subject, movement, timing, sound and effects.

Preserve player accessibility and reduced-motion settings.

Avoid unnecessary cinematic interruptions during ordinary feeding.

## 13. Replace paid UI dependency

Use roblox-ui as the primary free UI production system.

Create a custom FEED IT! theme based on the supplied reference:

- Dark lacquer panels.
- Imperial gold frames.
- Jade accent gems.
- Circular icon buttons.
- Elegant fantasy typography.
- Original icons.
- Compact layouts.

Maintain a single JSON specification for each interface.

Generate:

- PNG mockup.
- Roblox model representation.
- Luau builder.

Use the skill's verification tools to detect:

- Text clipping.
- Overlapping components.
- Unreachable buttons.
- Incorrect visibility.
- Mobile layout problems.
- Controller navigation problems.
- Dead labels.
- Missing settings.

Preserve functional gameplay bindings.

ForgeGUI is optional, not required.

## 14. World production

Use roblox-map to develop and validate Aetherwild Island and Dragonhaven.

Create the mountainous Chinese-inspired island around the Eternal Guardian.

Use the existing references for:

- Palace.
- Village architecture.
- Waterfalls.
- Mountain terrain.
- Central plaza.
- Bridges.
- Forests.
- Lighting.

Use mesh-based architectural craftsmanship and natural terrain.

Run the map prover and actual Studio movement tests.

Verify players can easily reach every important location.

Keep feeding and progression simple.

## 15. Sound production

Use roblox-sfx.

Find appropriately licensed sounds and verify their actual playback inside Studio.

Create reusable sound banks for:

- Feeding and chewing.
- Creature reactions.
- Evolution.
- Dragon roars.
- Fire breath.
- Golem movement.
- Ground impacts.
- Root attacks.
- UI.
- Waterfalls.
- Village ambience.
- Boss announcements.

Verify loading, duration, volume, permissions and spatial behaviour.

Do not ship silent or unavailable sound IDs.

## 16. Code engineering

Use roblox-code to strengthen existing systems.

Preserve the current project architecture unless a migration has a demonstrated benefit.

Apply:

- Server-authoritative gameplay.
- Centralized configuration.
- Pure game-rule modules.
- Automated tests.
- Type checking.
- Static analysis.
- Formatting.
- Remote validation.
- Secure persistence.
- Purchase receipt deduplication.
- Performance monitoring.

Do not rebuild the project around Knit or Rojo merely because the upstream skill uses them.

Integrate compatible improvements incrementally.

## 17. Specialized agent orchestration

Use roblox-build-orchestrator.

Adapt its seven-agent workflow to Codex's supported agent capabilities.

Independent workers may handle:

- Creature modelling.
- Environment modelling.
- Texture production.
- Animation.
- UI.
- VFX and sound.
- Gameplay testing.

Only one designated integration worker may modify the live Roblox Studio place at a time.

Use separate output directories for parallel workers.

Preserve the established hero-asset production order.

Do not allow agents to overwrite one another's Blender files or Roblox instances.

Maintain a ledger of failures, retries, interventions and completed gates.

## 18. Progression and world-boss systems

Preserve the simple gameplay loop:

COLLECT FOOD → FEED → GROW → EVOLVE → UNLOCK POWERS → FIGHT BOSSES → EARN REWARDS.

Maintain the production boss interval of 900 seconds.

Use roblox-liveops to simulate progression and detect:

- Slow first evolution.
- Confusing onboarding.
- Excessive grinding.
- Unreachable progression targets.
- Weak reward incentives.
- Unbalanced paid boosts.

Preserve the proposed 20, 30 and 50 Robux power-up tiers.

Identify conflicts between upstream monetization recommendations and existing project requirements.

Do not silently change the economy or activate purchases.

## 19. Quality assurance

Use every applicable validation tool provided by the skills.

Combine them with the existing FEED IT! visual and gameplay gates.

Require:

- Geometry validation.
- Silhouette comparison.
- Texture verification.
- Rig inspection.
- Animation contact sheets.
- Actual Roblox animation playback.
- Map accessibility proofs.
- UI verification.
- VFX previews.
- Sound playback verification.
- Gameplay regression tests.
- Performance measurements.

Record actual results.

Do not confuse an upstream author's successful test with a successful test of FEED IT!.

## 20. Market research and launch readiness

Use roblox-market-research, game-feasibility and roblox-game-ideas when evaluating the existing game's retention potential and future expansions.

Do not abandon FEED IT! merely because another genre is trending.

Use roblox-game-health after an authorized launch to evaluate actual player behaviour.

Do not invent analytics or player counts.

Do not publish publicly, spend money, create paid products or activate live purchases without explicit approval.

## 21. Permanent handoff

Update AGENTS.md so every future Codex session knows which skill to load for each task.

Create:

- docs/SKILL_REGISTRY.md
- docs/SKILL_COMPATIBILITY.md
- docs/ASSET_PIPELINE.md
- docs/UPSTREAM_ATTRIBUTION.md

Maintain the shared knowledge vault.

Preserve skill versions, applicable scripts, source assets, generated outputs and validation reports.

Ensure the second developer can reproduce the pipeline on another computer.

Never commit credentials or machine-specific secrets.

Never force-push or push directly to main.

## 22. Immediate execution

Begin by inspecting the existing project and installing or configuring the compatible skills.

Run a small, non-destructive smoke test of the modelling, rendering and validation pipeline.

Then apply the improved creature workflow to the existing dragon.

Continue with:

1. Dragon anatomy and facial refinement.
2. Eternal Guardian statue.
3. Longwei rig and animations.
4. Fully modelled and animated Bramble Golem.
5. Player creatures and mutations.
6. Detailed food.
7. Dragonhaven architecture.
8. Palace and terrain.
9. Vegetation.
10. Premium UI.
11. VFX and sound.
12. Integrated gameplay testing.

Fix known gameplay-critical defects whenever necessary.

Do not spend the entire session documenting the skills.

Use them to produce actual improvements.

The objective is to combine the existing FEED IT! master directives, Blender MCP, Roblox Studio MCP and SyphoDev's reusable engineering workflows into one professional, reproducible, free development pipeline.

BEGIN IMPLEMENTATION.
