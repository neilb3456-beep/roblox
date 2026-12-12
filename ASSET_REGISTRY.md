# Asset registry

| Asset | Source / location | Status | License or ownership |
| --- | --- | --- | --- |
| Main playable place | `FEED_IT.rbxlx` | Saved local place; 9/9 source parity | Original project |
| Seven creature templates | `ReplicatedStorage.CreatureAssets` inside place | Integrated; animation and visual quality incomplete | Original generated development assets; see `ASSET_LICENSES.md` |
| Bramble Golem six-mesh template | `ReplicatedStorage.EnemyAssets.BrambleGolem` inside place | Integrated and single-client boss checks passed; articulation still incomplete | Original generated development asset |
| Apple, Battery, Pepper foods | `ReplicatedStorage.FoodAssets` inside place | Integrated; Pepper shape needs art refinement | Original generated development assets |
| Orchard SnackTree | `ReplicatedStorage.EnvironmentAssets` inside place | Integrated; repeated appearance is a visual weakness | Original generated development asset |
| Eternal Guardian dragon monument | `assets/blender/EternalGuardian/` | **Draft, not imported**. Neck fixed; 7-mesh GLB re-import verified. Face and surface sculpting need further work | Original Blender procedural model by this project |
| Stone golem reference | `references/images/stone-golem-reference.png` | User-supplied reference only; do not ship or copy directly | Third-party ownership unspecified |
| Previous Studio screenshots | `evidence/` | Actual Play captures from dated checks | Project evidence, not promotional art |

Do not claim a Blender source model is an installed Roblox asset until its Roblox import and Play appearance are verified. Record any future third-party assets and their commercial permissions in `ASSET_LICENSES.md`.

## 2026-12-12 guardian revision v2 — Blender only

Created a separate deterministic source and editable model under `assets/blender/EternalGuardian/revisions/guardian_v2/`. The original modified `EternalGuardian.blend` was backed up to `backups/EternalGuardian_pre_revision_2026-12-12.blend`; SHA-256 matched at backup time and the original was not overwritten. Changes include a wider continuous coil, larger sculpted skull and jaw, carved belly plates, stronger shoulder/palm masses, layered jaw mane, horn roots and fangs. Actual local front, side, rear, three-quarter, head close-up and plaza-view renders are in the revision folder. Reimported GLB: 8 meshes, 25,614 triangles total, largest mesh 12,396 triangles. This is an anatomy revision, not an accepted final asset: the head remains cartoon-like, pillar dominates the composition, and one fang submesh has no UV layer. No reference dragon plates were found in the project; comparison used the existing draft and written art direction. Studio MCP is connected to an unrelated cloud place named Untitled Experience, so no asset was installed or gameplay-tested. Blender MCP remains disconnected; Blender background rendering and export passed.

BrambleGolem draft • assets/blender/BrambleGolem • 69 meshes, 6,880 triangles, 20 bones, 15 actions reimported. 28 meshes lack UVs. Slam contact needs work. No Studio import.

BrambleGolem revisions/contact_v2 • verified GLB 68 meshes, 7,192 tris, 29 bones, 15 actions. Contact checked only for slam. Painted UV atlas and Studio import pending.

Bramble contact_v2 • project art worker • BrambleGolem_v2.blend, revise.py, check.py, BrambleGolem_v2.glb. 7 materials, 68 meshes, 7192 triangles, 29 bones, 15 actions. Original procedural work. See ANIMATION_REGISTRY.md. Painted atlas, UV overlap inspection, art approval, import and playback remain open.
Material kit • project materials worker • assets/materials/build.py and catalog.json. Twelve original sets with four maps each. Studio application pending permission.
