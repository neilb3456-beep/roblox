# Bramble Golem • contact V2

Run Blender 5.2.5 LTS in this directory with `blender -b --factory-startup -t 4 --python-exit-code 1 -P revise.py`. The script reads the original BrambleGolem.blend two levels up and rebuilds only V2. Repeat the export test independently with `blender -b --factory-startup -t 4 --python-exit-code 1 -P check.py`. Retain slam.json next to these scripts. The original study is unchanged.

This rig adds a chest joint, eight animated fingers, blended arm tendon weights, planar foot contact, capped root meshes and a shared UV layout. Its 30 FPS ground slam now lifts overhead, lands on frame 34, holds through 38 and returns to rest on 60. The prior right fingertips were 2.202 Blender units above ground at frame 34. After reimport both hands land within 0.000002 units and the feet stay planted. These are offline Blender checks.

The initial validation found a below-ground unweighted sphere. The separate probe.py compared the GLB node list against imported objects and identified an importer-only Icosphere. The revised validator requires all 68 exported mesh names to match, records any extra importer objects, and tests all 7,192 exported triangles. The final run passed. The contact sheet renders reimported frames 1, 26, 32, 34 and 44, left to right.

Remaining work includes painted atlas, UV overlap and texel-density inspection, more natural stone and foliage detailing, refinement of the other 14 inherited clips and real Studio import/playback. The other actions exist but their motion has not been certified. Keep the current gameplay boss active until the proposed timing markers have been bound and tested against server-authored attack timing.
