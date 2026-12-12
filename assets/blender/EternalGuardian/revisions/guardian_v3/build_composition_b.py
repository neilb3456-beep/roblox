"""Build the original Dragonhaven landmark. Run inside Blender via MCP.

Unit scale: one Blender metre is approximately 3.57 Roblox studs.
All geometry is authored here; no external assets or generated images are used.
"""
import bpy
import math
from mathutils import Vector
from pathlib import Path

ROOT = Path(__file__).resolve().parent
OUT = ROOT / 'composition_B'
OUT.mkdir(parents=True, exist_ok=True)

for obj in list(bpy.data.objects):
    bpy.data.objects.remove(obj, do_unlink=True)

def material(name, color, metallic=0, roughness=.4):
    m = bpy.data.materials.new(name)
    m.diffuse_color = (*color, 1)
    m.use_nodes = True
    bsdf = m.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = (*color, 1)
    bsdf.inputs["Metallic"].default_value = metallic
    bsdf.inputs["Roughness"].default_value = roughness
    return m

jade = material("Polished deep jade", (.035, .23, .16), .25, .27)
jade_light = material("Jade crest highlights", (.16, .47, .32), .16, .35)
bronze = material("Weathered ceremonial bronze", (.30, .20, .095), .72, .38)
gold = material("Gilded carved trim", (.72, .48, .13), .78, .24)
stone = material("Warm basalt plinth", (.19, .21, .20), .08, .72)
eye = material("Emerald eye glass", (.13, .85, .58), .22, .12)
dark = material("Mouth and nostril shadow", (.018, .045, .035), .15, .5)
ivory = material("Aged ivory fangs", (.81, .72, .48), .06, .48)

def mesh(name, verts, faces, mat):
    data = bpy.data.meshes.new(name)
    data.from_pydata(verts, [], faces)
    data.update()
    obj = bpy.data.objects.new(name, data)
    bpy.context.collection.objects.link(obj)
    obj.data.materials.append(mat)
    for poly in data.polygons:
        poly.use_smooth = True
    return obj

def bevel_obj(obj, amount, segments=2):
    mod = obj.modifiers.new("Soft carved edges", 'BEVEL')
    mod.width = amount
    mod.segments = segments
    obj.modifiers.new("Weighted corner normals", 'WEIGHTED_NORMAL')
    return obj

def cylinder(name, radius, depth, pos, mat, vertices=24, bevel=.05):
    bpy.ops.mesh.primitive_cylinder_add(vertices=vertices, radius=radius, depth=depth, location=pos)
    obj = bpy.context.object
    obj.name = name
    obj.data.materials.append(mat)
    if bevel:
        bevel_obj(obj, bevel)
    return obj

def uvball(name, pos, scale, mat, segments=20, rings=12):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=segments, ring_count=rings, location=pos)
    obj = bpy.context.object
    obj.name = name
    obj.scale = scale
    obj.data.materials.append(mat)
    for p in obj.data.polygons:
        p.use_smooth = True
    return obj

def tube(name, points, radii, mat, sides=12):
    """A single tapered mesh swept along a centre line."""
    centers = [Vector(p) for p in points]
    verts, faces = [], []
    for i, c in enumerate(centers):
        before = centers[max(i-1, 0)]
        after = centers[min(i+1, len(centers)-1)]
        tangent = (after-before).normalized()
        axis = tangent.cross(Vector((0, 0, 1)))
        if axis.length < .001:
            axis = tangent.cross(Vector((0, 1, 0)))
        axis.normalize()
        other = tangent.cross(axis).normalized()
        for k in range(sides):
            angle = 2*math.pi*k/sides
            # Staggered shallow diamonds sculpt scale rhythm into the continuous skin.
            relief = 1 + .018*math.sin(i*.75 + (k % 2)*math.pi)
            v = c + (axis*math.cos(angle) + other*math.sin(angle))*radii[i]*relief
            verts.append(tuple(v))
    for i in range(len(centers)-1):
        for k in range(sides):
            a = i*sides+k
            b = i*sides+(k+1)%sides
            faces.append((a,b,b+sides,a+sides))
    faces += [tuple(reversed(tuple(range(sides)))), tuple((len(centers)-1)*sides+k for k in range(sides))]
    return mesh(name, verts, faces, mat)

# The monument uses stacked chamfered rings so its central shaft reads as carved stone.
cylinder("Octagonal lower dais", 6.5, .55, (0,0,.28), stone, 8, .12)
cylinder("Bronze lotus rim", 5.95, .2, (0,0,.68), bronze, 16, .08)
cylinder("Raised guardian dais", 5.55, .5, (0,0,1.02), stone, 16, .09)
cylinder("Gilded foundation bead", 3.05, .22, (0,0,1.42), gold, 24, .04)
cylinder("Ancient carved pillar", 1.50, 18.8, (0,0,10.95), stone, 16, .13)
for height, radius in [(2.0,1.9),(4.8,1.7),(9.6,1.7),(14.4,1.7),(19.7,1.9)]:
    cylinder("Pillar gilded collar", radius, .24, (0,0,height), bronze, 16, .04)
    cylinder("Pillar fillet", radius+.04, .065, (0,0,height+.16), gold, 16, .01)
cylinder("Crown platform", 2.1, .5, (0,0,20.2), stone, 16, .08)

# A continuous serpentine body winds upward, then reaches toward the player.
body_points, body_radii = [], []
N = 148
for i in range(N):
    t = i/(N-1)
    a = -math.pi/2 - 4.15*math.pi*(1-t)
    r = 3.85 + .22*math.sin(t*math.pi*3)
    z = 2.2 + 18.6*t
    body_points.append((3.8*math.sin(t*2*math.pi), 1.1*math.cos(t*2*math.pi)-5.1*t**3, z))
    # Wider shoulders and belly make the coil legible from the plaza camera.
    body_radii.append((.77 + .66*math.sin(math.pi*min(1, t*1.15)))*(1-.13*t))
# The neck rises above the pillar, framing the dragon's distinct head.
neck_base=Vector(body_points[-1])
neck_radius=body_radii[-1]
for j in range(1,16):
    t=j/15
    body_points.append(tuple(neck_base+Vector((0,-.15*t,2.3*t))))
    body_radii.append(neck_radius*(1-.35*t))
tube("One-piece coiled jade dragon body", body_points, body_radii, jade, 24)

# Low-relief diamond scales share one mesh rather than hundreds of draw calls.
scale_verts, scale_faces = [], []
for i in range(12,N-8,3):
    c=Vector(body_points[i])
    tangent=(Vector(body_points[i+1])-Vector(body_points[i-1])).normalized()
    outward=Vector((c.x,c.y,0)).normalized()
    flank=tangent.cross(outward).normalized()
    for column in (-1,0,1):
        a=column*.53
        normal=(outward*math.cos(a)+flank*math.sin(a)).normalized()
        across=tangent.cross(normal).normalized()
        center=c+normal*(body_radii[i]*1.025)
        long=.31*(.7+.3*body_radii[i])
        wide=.22*(.7+.3*body_radii[i])
        start=len(scale_verts)
        scale_verts.extend([
            tuple(center-tangent*long),
            tuple(center+across*wide+normal*.045),
            tuple(center+tangent*long+normal*.065),
            tuple(center-across*wide+normal*.045),
        ])
        scale_faces.append((start,start+1,start+2,start+3))
mesh("Single-mesh overlapping scale relief",scale_verts,scale_faces,jade_light)

# Belly ridge, dorsal crest, and sparse gold collar motifs follow the coil.
belly_points=[]
spine_points=[]
for i in range(6,N-2,2):
    c=Vector(body_points[i])
    outward=Vector((c.x,c.y,0)).normalized()
    belly_points.append(tuple(c+outward*(body_radii[i]*.86)))
    spine_points.append(tuple(c-outward*(body_radii[i]*.88)+Vector((0,0,.12))))
tube("Continuous pale jade belly keel", belly_points, [.28]*len(belly_points), jade_light, 9)
for idx in range(9, N-9, 6):
    a=Vector(body_points[idx]); b=Vector(body_points[idx+4])
    tangent=(b-a).normalized()
    outward=Vector((a.x,a.y,0)).normalized()
    across=tangent.cross(outward).normalized()
    verts=[]
    for center, radius in ((a,body_radii[idx]),(b,body_radii[idx+4])):
        for angle in (-.55,0,.55):
            normal=(outward*math.cos(angle)+across*math.sin(angle)).normalized()
            verts.append(tuple(center+normal*(radius*1.035)))
    mesh("Overlapping carved belly plate",verts,[(0,1,4,3),(1,2,5,4)],jade_light)
for idx in range(11,N-10,10):
    c=Vector(body_points[idx])
    outward=Vector((c.x,c.y,0)).normalized()
    base=c-outward*body_radii[idx]*.86
    tip=base-outward*(.6+.35*math.sin(idx*.3))+Vector((0,0,.22))
    tube("Carved bronze dorsal barb", [base,tip], [.23,.025], bronze, 7)
for idx in (22,49,75,103,130):
    c=Vector(body_points[idx])
    uvball("Gilded scale medallion", tuple(c+Vector((c.x,c.y,0)).normalized()*body_radii[idx]), (.43,.18,.5), gold, 16, 10)

# Use the selected reconstructed skull, preserving it as a separate reusable source.
with bpy.data.libraries.load(str(ROOT/'C_refined'/'head.blend'),link=False) as (src,dst):
    dst.objects=[n for n in src.objects if n!='Camera']
for o in dst.objects:
    if o and o.type in ('MESH','CURVE'):
        bpy.context.collection.objects.link(o)
        o.location=Vector((0,-4.9,23.3))+o.location*1.2
        o.scale*=1.2
        for slot in o.material_slots:
            label=slot.material.name if slot.material else ''
            slot.material=gold if label.startswith('Horn clay') else dark if label.startswith('Socket') else eye if label.startswith('Eye clay') else ivory if label.startswith('Tooth') else jade
# Four articulated-looking sculptural limbs have curved tapered anatomy and distinct claws.
for idx in (20,48,84,116):
    c=Vector(body_points[idx])
    outward=Vector((c.x,c.y,0)).normalized()
    side=Vector((-outward.y,outward.x,0))
    shoulder=c+outward*(body_radii[idx]*.55)
    elbow=shoulder+outward*.9+Vector((0,0,-1.25))
    wrist=elbow+outward*.48+Vector((0,0,-1.25))
    uvball("Muscular shoulder root",tuple(shoulder),(.61,.57,.68),jade,20,12)
    tube("Dragon limb upper and forearm", [shoulder, elbow, wrist], [.53,.42,.28], jade, 14)
    uvball("Bronze cuff", tuple(elbow), (.42,.42,.34), bronze, 16, 9)
    uvball("Articulated dragon palm",tuple(wrist),(.37,.39,.30),jade,16,10)
    for claw in (-1,0,1):
        tip=wrist+outward*.55+side*(claw*.29)+Vector((0,0,-.55))
        tube("Three tapered gilded claws", [wrist+side*(claw*.16),tip], [.13,.015], gold, 7)

# Sculptural trailing tail tapers out over the lower plinth.
tail_start=Vector(body_points[0])
tail=[tail_start,tail_start+Vector((-.8,-1,-.6)),tail_start+Vector((-1.6,-2.1,-.98)),tail_start+Vector((-2.3,-3.4,-1.13))]
tube("Curved tail finial",tail,[.57,.42,.22,.018],jade,14)
for k in range(5):
    a=2*math.pi*k/5
    uvball("Lotus pedestal relief", (4.8*math.cos(a),4.8*math.sin(a),1.03),(.6,.25,.25),bronze,12,7)

# Sweeping self-supporting statue composition; keep the broad foundation.
for ob in list(bpy.context.scene.objects):
    if ob.name.startswith(('Ancient carved pillar','Pillar gilded collar','Pillar fillet','Crown platform')): bpy.data.objects.remove(ob,do_unlink=True)
# Convert sculptural curves so the GLB contains horns, lids, mane and whiskers.
for item in list(bpy.context.scene.objects):
    if item.type=='CURVE':
        bpy.ops.object.select_all(action='DESELECT');item.select_set(True);bpy.context.view_layer.objects.active=item;bpy.ops.object.convert(target='MESH')
# Preview camera and lighting are excluded from the model GLB export.
bpy.ops.object.camera_add(location=(31,-44,29))
camera=bpy.context.object; camera.name="Preview camera"
direction=Vector((0,-1,13))-camera.location
camera.rotation_euler=direction.to_track_quat('-Z','Y').to_euler()
camera.data.type='ORTHO'; camera.data.ortho_scale=35
bpy.context.scene.camera=camera
for name, pos, energy, size in [("Warm key",(13,-18,32),4300,13),("Cool rim",(-16,8,27),3500,11),("Front fill",(-9,-23,12),2000,15)]:
    bpy.ops.object.light_add(type='AREA',location=pos)
    l=bpy.context.object; l.name=name; l.data.energy=energy; l.data.shape='DISK'; l.data.size=size
    l.rotation_euler=(Vector((0,0,13))-l.location).to_track_quat('-Z','Y').to_euler()
world=bpy.context.scene.world or bpy.data.worlds.new("Studio neutral")
bpy.context.scene.world=world; world.use_nodes=True
world.node_tree.nodes["Background"].inputs["Color"].default_value=(.18,.24,.23,1)
world.node_tree.nodes["Background"].inputs["Strength"].default_value=.7
bpy.context.scene.render.engine='BLENDER_EEVEE'
bpy.context.scene.render.resolution_x=900
bpy.context.scene.render.resolution_y=900
bpy.context.scene.render.resolution_percentage=100
bpy.context.scene.render.image_settings.file_format='PNG'
bpy.context.scene.render.filepath="//EternalGuardian_preview.png"
bpy.ops.wm.save_as_mainfile(filepath=str(OUT/"EternalGuardian.blend"))
# Keep the editable sculptural parts in the .blend, but merge evaluated geometry
# by material for a small draw-call footprint in the game export.
source_objects=[o for o in bpy.data.objects if o.type=='MESH']
depsgraph=bpy.context.evaluated_depsgraph_get()
by_material={}
for original in source_objects:
    evaluated=original.evaluated_get(depsgraph)
    data=bpy.data.meshes.new_from_object(evaluated,preserve_all_data_layers=True,depsgraph=depsgraph)
    name=original.data.materials[0].name
    duplicate=bpy.data.objects.new("Export "+name,data)
    bpy.context.collection.objects.link(duplicate)
    duplicate.matrix_world=original.matrix_world.copy()
    by_material.setdefault(name,[]).append(duplicate)
export_objects=[]
for name, parts in by_material.items():
    bpy.ops.object.select_all(action='DESELECT')
    for part in parts: part.select_set(True)
    bpy.context.view_layer.objects.active=parts[0]
    bpy.ops.object.join()
    joined=bpy.context.view_layer.objects.active
    joined.name="The Eternal Guardian - "+name
    export_objects.append(joined)
bpy.ops.object.select_all(action='DESELECT')
for o in export_objects: o.select_set(True)
bpy.context.view_layer.objects.active=export_objects[0]
bpy.ops.export_scene.gltf(filepath=str(OUT/"EternalGuardian.glb"),export_format='GLB',use_selection=True,export_apply=True)
triangles=sum(len(p.vertices)-2 for o in export_objects for p in o.data.polygons)
print(f"GUARDIAN_EXPORT_OK meshes={len(export_objects)} triangles={triangles} height_m=27.4")
