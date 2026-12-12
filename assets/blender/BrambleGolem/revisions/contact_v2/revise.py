"""Blender background. Consume the immutable v1 study, export a separate character."""
import bpy, bmesh, math, json, sys
from mathutils import Quaternion, Vector
from pathlib import Path
OUT=Path(__file__).resolve().parent
spec=json.loads((OUT/'slam.json').read_text(encoding='utf-8-sig'))
bpy.ops.wm.open_mainfile(filepath=str(OUT.parents[1]/'BrambleGolem.blend'),load_ui=False)
bpy.context.preferences.filepaths.save_version=0
scene=bpy.context.scene
rig=bpy.data.objects['BrambleGolem_Rig']
meshes=[o for o in scene.objects if o.type=='MESH']
scene.render.filepath='//render/'
scene.frame_set(1)
def lowest(objects):
    dg=bpy.context.evaluated_depsgraph_get()
    return min((e.matrix_world@v.co).z for e in (o.evaluated_get(dg) for o in objects) for v in e.data.vertices)
def fingers(side):
    return [o for o in meshes if o.name.startswith('articulated finger '+side)]
def activate(o):
    bpy.ops.object.select_all(action='DESELECT')
    bpy.context.view_layer.objects.active=o
    o.select_set(True)

old=bpy.data.actions['ground_slam']
rig.animation_data.action=old
scene.frame_set(34)
prior=lowest(fingers('R'))
rig.animation_data.action=bpy.data.actions['idle_breath']
scene.frame_set(1)
bpy.data.actions.remove(old)
activate(rig)
bpy.ops.object.mode_set(mode='EDIT')
eb=rig.data.edit_bones
chest=eb.new('chest')
chest.head=(0,0,3.4)
chest.tail=(0,0,4.4)
chest.parent=eb['spine']
for name in ['neck','core','shoulder_L','shoulder_R']:
    eb[name].parent=chest
for side in 'LR':
    for i,o in enumerate(sorted(fingers(side),key=lambda o:o.name)):
        bone=eb.new('finger_'+side+str(i))
        bone.parent=eb['hand_'+side]
        bone.head=(o.data.vertices[0].co.x,-.61,1.09)
        bone.tail=(bone.head.x,-1,.52)
        o.vertex_groups[0].name=bone.name
bpy.ops.object.mode_set(mode='OBJECT')
for o in meshes:
    if o.name.startswith(('broad stable foot','root shin')):
        for v in o.data.vertices:
            v.co.z=max(v.co.z, -o.location.z/o.scale.z)
    if o.name.startswith('living '):
        # Anchor the proximal ring to the adjacent joint, blend across the middle.
        parent=rig.data.bones[o.vertex_groups[0].name].parent.name
        g=o.vertex_groups.new(name=parent)
        for j,w in enumerate([.95,.38,.04]):
            indices=list(range(9*j,9*j+9))
            g.add(indices,w,'REPLACE')
            o.vertex_groups[0].add(indices,1-w,'REPLACE')
    if o.name.startswith('chest binding'):
        o.vertex_groups[0].name='chest'
    if o.data.uv_layers: continue
    # All hand-authored tubes in the original draft were open at both ends.
    bm=bmesh.new()
    bm.from_mesh(o.data)
    bmesh.ops.holes_fill(bm,edges=[e for e in bm.edges if e.is_boundary],sides=9)
    bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces))
    bmesh.ops.triangulate(bm,faces=[f for f in bm.faces if len(f.verts)>4])
    bm.to_mesh(o.data)
    bm.free()
    o.data.uv_layers.new(name='UVMap')

# Shared atlas. Normalize nonuniform object scales before calculating UV areas.
activate(meshes[0])
for o in meshes:o.select_set(True)
bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
bpy.ops.object.mode_set(mode='EDIT')
bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(68),island_margin=.002)
bpy.ops.uv.select_all(action='SELECT')
bpy.ops.uv.average_islands_scale()
bpy.ops.uv.pack_islands(rotate=True,margin=.002,shape_method='CONVEX')
bpy.ops.object.mode_set(mode='OBJECT')
activate(rig)
action=bpy.data.actions.new('ground_slam')
action.use_fake_user=True
rig.animation_data.action=action
bones=rig.pose.bones
def rotate(name,degrees):
    b=bones[name]
    axis=b.bone.matrix_local.to_quaternion().inverted() @ Vector((1,0,0))
    b.rotation_euler=Quaternion(axis,math.radians(degrees)).to_euler('XYZ')
for frame,spine,upper,lower,head,curl in spec['poses']:
    for b in bones:
        b.rotation_mode='XYZ'
        b.rotation_euler=(0,0,0)
        b.location=(0,0,0)
    rotate('spine',spine*.7)
    rotate('chest',spine*.3)
    rotate('head',head)
    for side in 'LR':
        rotate('arm_'+side+'_upper',upper)
        rotate('arm_'+side+'_lower',lower)
        for i in range(4): rotate('finger_'+side+str(i),curl)
    bpy.context.view_layer.update()
    if frame in (34,38):
        for side in 'LR':
            shift=lowest(fingers(side))
            b=bones['shoulder_'+side]
            # Shoulder girdle compresses toward ground. No root translation or foot slide.
            b.location=b.matrix.to_3x3().inverted() @ Vector((0,0,-shift))
            print('drop',side,shift)
    for b in bones:
        b.keyframe_insert('rotation_euler',frame=frame)
        b.keyframe_insert('location',frame=frame)
for name,frame in spec['events'].items():
    marker=action.pose_markers.new(name)
    marker.frame=frame
for frame in range(1,61):
    scene.frame_set(frame)
    h=lowest(fingers('R'))
    if frame%5==0 or 30<=frame<=39:print('height',frame,round(h,4))
scene.frame_set(1)
bpy.ops.wm.save_as_mainfile(filepath=str(OUT/'BrambleGolem_v2.blend'))
activate(rig)
for o in meshes:o.select_set(True)
bpy.ops.export_scene.gltf(filepath=str(OUT/'BrambleGolem_v2.glb'),export_format='GLB',
    use_selection=True,export_animations=True,export_animation_mode='ACTIONS',export_force_sampling=True)
print('prior clearance',prior)
exec(compile((OUT/'check.py').read_text(encoding='utf-8-sig'),'check.py','exec'))

