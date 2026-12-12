import bpy,json,struct
b=open('BrambleGolem_v2.glb','rb').read()
nodes={n['name'] for n in json.loads(b[20:20+struct.unpack_from('<I',b,12)[0]])['nodes'] if 'mesh' in n}
bpy.ops.wm.read_factory_settings(use_empty=True)
print('before',list(bpy.data.objects))
bpy.ops.import_scene.gltf(filepath='BrambleGolem_v2.glb')
obs={o.name for o in bpy.data.objects if o.type=='MESH'}
print('delta',len(nodes),len(obs),nodes-obs, obs-nodes)
for o in bpy.data.objects:
 if o.type=='MESH' and any(not v.groups for v in o.data.vertices): print('bad',o.name, o.parent, len(o.data.vertices),[g.name for g in o.vertex_groups])

