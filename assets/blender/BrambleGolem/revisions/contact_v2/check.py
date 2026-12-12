"""Reimport at authoring frame rate, sample every slam pose and render from the exported rig."""
import bpy, json, math
from pathlib import Path
from mathutils import Vector, Matrix
OUT=Path(__file__).resolve().parent
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
scene.render.fps=30
bpy.ops.import_scene.gltf(filepath=str(OUT/'BrambleGolem_v2.glb'))
# Blender may create a 42-vertex control sphere for the armature. Check every
# exported mesh node by name, and record any additional importer-only objects.
import struct
data=(OUT/'BrambleGolem_v2.glb').read_bytes()
doc=json.loads(data[20:20+struct.unpack_from('<I',data,12)[0]])
nodes=[n['name'] for n in doc['nodes'] if 'mesh' in n]
assert len(nodes)==len(set(nodes))==len(doc['meshes'])
meshes=[scene.objects[n] for n in nodes]
extras=[o.name for o in scene.objects if o.type=='MESH' and o.name not in nodes]
rig=next(o for o in scene.objects if o.type=='ARMATURE')
actions=sorted(a.name for a in bpy.data.actions)
rig.animation_data.action=bpy.data.actions['ground_slam']
start=int(rig.animation_data.action.frame_range.x)
print('range',rig.animation_data.action.frame_range[:])
report=dict(importer_only=extras,bones=len(rig.data.bones), meshes=len(meshes),actions=actions,triangles=0,
            missing_uv=[],out_of_bounds_uv=0,zero_area_uv=0,unweighted_vertices=0)
for o in meshes:
    m=o.data
    m.calc_loop_triangles()
    report['triangles']+=len(m.loop_triangles)
    report['unweighted_vertices']+=sum(not v.groups for v in m.vertices)
    if not m.uv_layers:
        report['missing_uv'].append(o.name)
        continue
    uv=m.uv_layers.active.data
    report['out_of_bounds_uv']+=sum(not(-.00001<=n<=1.00001) for item in uv for n in item.uv)
    for tri in m.loop_triangles:
        a,b,c=[uv[i].uv for i in tri.loops]
        report['zero_area_uv']+=abs((b-a).cross(c-a))<1e-10
print(report)
poses=[1,26,32,34,44]
clearances=[]
sheet=[]
first=None
slide=0
penetration=0
for frame in range(1,61):
    scene.frame_set(start+frame-1)
    dg=bpy.context.evaluated_depsgraph_get()
    mins={}
    feet=[]
    for obj in meshes:
        o=obj.evaluated_get(dg)
        verts=[o.matrix_world@v.co for v in o.data.vertices]
        mins[obj.name]=min(v.z for v in verts)
        if obj.name.startswith('broad stable foot'): feet.extend(verts)
        if frame in poses:
            copy=bpy.data.meshes.new_from_object(o)
            sheet.append((frame,copy,o.matrix_world.copy()))
    if first is None:first=feet
    slide=max(slide,max((v-w).length for v,w in zip(feet,first)))
    penetration=min(penetration,min(mins.values()))
    clearances.append([round(min(h for n,h in mins.items() if n.startswith('articulated finger '+s)),6) for s in 'LR'])
report.update(contact_frames=[i+1 for i,h in enumerate(clearances) if max(abs(n) for n in h)<.001],
              feet_max_drift=slide,min_world_z=penetration,impact_z=clearances[33],
              clearance_at_peak=clearances[25],samples=60,source_fps=30)
print(report)
(OUT/'export_validation.json').write_text(json.dumps(report,indent=2))
for obj in meshes:obj.hide_render=True
for frame,mesh,matrix in sheet:
    o=bpy.data.objects.new('pose',mesh)
    scene.collection.objects.link(o)
    o.matrix_world=Matrix.Translation(((poses.index(frame)-2)*9,0,0)) @ Matrix.Rotation(.38,4,'Z') @ matrix
scene.world=bpy.data.worlds.new('Backdrop')
scene.world.color=(.15,.19,.24)
bpy.ops.mesh.primitive_plane_add(size=100)
mat=bpy.data.materials.new('Slate')
mat.diffuse_color=(.08,.12,.15,1)
bpy.context.object.data.materials.append(mat)
bpy.ops.object.light_add(type='SUN',location=(0,-8,13))
sun=bpy.context.object
sun.rotation_euler=(.6,-.45,0)
sun.data.energy=3.2
sun.data.angle=.22
bpy.ops.object.camera_add(location=(0,-35,10))
cam=bpy.context.object
cam.rotation_euler=(Vector((0,-1,3.8))-cam.location).to_track_quat('-Z','Y').to_euler()
cam.data.type='ORTHO'
cam.data.ortho_scale=48
scene.camera=cam
scene.render.engine='CYCLES'
scene.cycles.samples=3
scene.cycles.max_bounces=2
scene.cycles.use_denoising=True
scene.render.resolution_x=1750
scene.render.resolution_y=405
scene.render.image_settings.file_format='PNG'
scene.render.filepath=str(OUT/'slam_contact.png')
bpy.ops.render.render(write_still=True)
assert report['contact_frames']==[34,35,36,37,38] and slide<.001 and penetration>-.001
assert len(actions)==15 and not any(report[k] for k in ('missing_uv','out_of_bounds_uv','zero_area_uv','unweighted_vertices'))


