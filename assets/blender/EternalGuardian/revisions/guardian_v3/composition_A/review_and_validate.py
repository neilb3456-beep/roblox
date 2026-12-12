import bpy, json
from pathlib import Path
from mathutils import Vector
out=Path(bpy.data.filepath).parent
scene=bpy.context.scene
camera=scene.camera
scene.render.engine='BLENDER_WORKBENCH'
scene.display.shading.color_type='MATERIAL'
scene.display.shading.light='STUDIO'
scene.display.shading.show_shadows=True
scene.render.resolution_x=900
scene.render.resolution_y=900
scene.render.resolution_percentage=100
for label,pos,target,scale in [('head_closeup',(11,-22,27),(0,-5.6,23.5),9),('full_body',(16,-40,17),(0,0,13),37),('rear',(-26,23,28),(0,0,14),35),('plaza_view',(22,-39,9),(0,0,13),39)]:
    camera.location=pos
    camera.rotation_euler=(Vector(target)-camera.location).to_track_quat('-Z','Y').to_euler()
    camera.data.type='ORTHO'
    camera.data.ortho_scale=scale
    scene.render.filepath=str(out/f'EternalGuardian_{label}.png')
    bpy.ops.render.render(write_still=True)
    print('REVIEW_RENDER',label)
scene.render.engine='BLENDER_EEVEE'
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(out/'EternalGuardian.glb'))
meshes=[o for o in bpy.data.objects if o.type=='MESH']
counts=[]
for o in meshes:
    o.data.calc_loop_triangles()
    counts.append({'name':o.name,'triangles':len(o.data.loop_triangles),'uv_layers':len(o.data.uv_layers)})
report={'mesh_count':len(meshes),'triangles_total':sum(x['triangles'] for x in counts),'max_mesh_triangles':max(x['triangles'] for x in counts),'submeshes':counts}
(out/'geometry_review.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
print('GEOMETRY_REVIEW',json.dumps({'mesh_count':report['mesh_count'],'triangles_total':report['triangles_total'],'max_mesh_triangles':report['max_mesh_triangles']}))
