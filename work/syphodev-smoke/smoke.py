import bpy, json, os
from mathutils import Vector
scene=bpy.context.scene
bpy.ops.object.select_all(action='SELECT'); bpy.ops.object.delete(use_global=False)
bpy.ops.mesh.primitive_uv_sphere_add(segments=16, ring_count=8, location=(0,0,0))
hero=bpy.context.object; hero.name='Smoke_Test_Creature'; hero.scale=(1.0,0.75,0.8)
bpy.ops.object.shade_smooth()
mat=bpy.data.materials.new('Smoke_Jade'); mat.use_nodes=True; bsdf=mat.node_tree.nodes.get('Principled BSDF'); bsdf.inputs['Base Color'].default_value=(0.025,0.42,0.16,1); bsdf.inputs['Roughness'].default_value=0.32; hero.data.materials.append(mat)
bpy.ops.object.camera_add(location=(3,-5,2.7)); camera=bpy.context.object; camera.rotation_euler=(Vector((0,0,0))-camera.location).to_track_quat('-Z','Y').to_euler(); scene.camera=camera
bpy.ops.object.light_add(type='AREA', location=(0,-3,4)); bpy.context.object.data.energy=650; bpy.context.object.data.shape='DISK'; bpy.context.object.data.size=4; scene.world.color=(0.12,0.12,0.12)
scene.render.engine='BLENDER_EEVEE'; scene.view_settings.view_transform='Standard'; scene.render.resolution_x=256; scene.render.resolution_y=256; scene.render.resolution_percentage=100
scene.render.image_settings.file_format='PNG'; scene.render.filepath=os.path.join(os.path.dirname(__file__),'smoke.png')
bpy.ops.render.render(write_still=True)
mesh=hero.data; report={'blender':bpy.app.version_string,'objects':len(scene.objects),'verts':len(mesh.vertices),'faces':len(mesh.polygons),'triangles':sum(len(p.vertices)-2 for p in mesh.polygons),'render_exists':os.path.isfile(scene.render.filepath),'render':os.path.basename(scene.render.filepath)}
with open(os.path.join(os.path.dirname(__file__),'report.json'),'w',encoding='utf-8') as f: json.dump(report,f,indent=2)
print('SYPODEV_SMOKE_REPORT='+json.dumps(report))



