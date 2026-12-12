import bpy,json
from pathlib import Path
p=Path(__file__).resolve().parent
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(p/'BrambleGolem.glb'))
meshes=[o for o in bpy.data.objects if o.type=='MESH']
arms=[o for o in bpy.data.objects if o.type=='ARMATURE']
for o in meshes:o.data.calc_loop_triangles()
report={'reimport_meshes':len(meshes),'reimport_triangles':sum(len(o.data.loop_triangles) for o in meshes),'reimport_bones':len(arms[0].data.bones) if arms else 0,'reimport_actions':sorted(a.name for a in bpy.data.actions),'objects_without_uv':[o.name for o in meshes if not o.data.uv_layers]}
(p/'export_validation.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
print('BRAMBLE_EXPORT_REIMPORT',json.dumps(report))
