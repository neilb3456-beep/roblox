# Dragonhaven material studies

Original FEED IT procedural textures. No third-party artwork, downloads or account access. These are local authoring inputs. No Roblox image IDs have been assigned.

[Contact sheet](contact.png) pairs the base color and a simple directional relief preview for each surface. Preview lighting illustrates normals only. Confirm actual reflections, readability, scale and seams in Studio on representative geometry before approval.

| Left pair | Right pair |
|---|---|
| Wet flagstone | Granite |
| Polished jade | Dark roof tile |
| Crimson lacquer | Imperial gold |
| Aged bronze | Natural wood |
| Bark | Foliage |
| Cloth | Ivory horn |

## Reproduce

Run `python assets/materials/build.py` from the project root with NumPy available. Run `python assets/materials/build.py --verify` to compare each saved PNG, the preview and [catalog](catalog.json) byte for byte against a fresh computation. Tested with Blender's Python and NumPy 2.3.4. A different zlib version can affect compressed file hashes.

Each tile uses four 256 × 256 PNGs. ColorMap is sRGB. NormalMap uses tangent-space +Y. Read RoughnessMap and MetalnessMap as linear scalar data. Each surface has a suggested native base and scale in the catalog. Metric checks independently re-evaluate shifted samples across both tile boundaries, check positive normal Z, limit normal length error to 0.008 and compare mean scalar responses to design targets within 0.003.

## Integration

Use the catalog swatch on the suggested native material as a temporary approximation. For approved Roblox **Image** assets, assign the four matching maps to a MaterialVariant and use its corresponding base material and name on the part. Start with a white part tint to avoid doubling color. Use SurfaceAppearance for UV-mapped meshes. Inspect roofs along their slopes and timber along the grain. Check tiling at grazing angles, in full sun and in shadow. Foliage is an opaque background canopy texture. It needs dedicated silhouette geometry for close use.

Separate repeatable maps preserve edge wrapping. Atlas baking, final UV density and padding depend on the receiving mesh. No rendering in Studio or device performance has been verified for these files.
