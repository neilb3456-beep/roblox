"""Deterministic Bramble Golem art/rig/animation draft. Blender 5.2 background compatible."""
import bpy, math, json, random
from pathlib import Path
from mathutils import Vector

OUT=Path(__file__).resolve().parent
random.seed(1847)
bpy.ops.wm.read_factory_settings(use_empty=True)

def material(name, color, rough=.8, metal=0, emission=None):
    m=bpy.data.materials.new(name);m.diffuse_color=(*color,1)
    m.use_nodes=True;p=m.node_tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=(*color,1);p.inputs['Roughness'].default_value=rough;p.inputs['Metallic'].default_value=metal
    if emission:p.inputs['Emission Color'].default_value=(*emission,1);p.inputs['Emission Strength'].default_value=1.4
    return m
granite=material('Weathered warm granite',(.37,.35,.30));stone_light=material('Facial and edge stone',(.48,.47,.39))
bark=material('Ancient bark',(.23,.16,.10));bark_light=material('Root growth rings',(.35,.22,.12))
moss=material('Living moss',(.16,.32,.13));jade=material('Emerald crystal',(.07,.38,.22),.24,.08,(.13,.70,.37))
socket=material('Deep facial recess',(.055,.065,.045));gold=material('Aged root brass',(.48,.34,.12),.4,.55)

# All game geometry is weighted to the armature; rigid stone can move on a bone,
# while authored root strips span shoulder/elbow or hip/knee bones.
bpy.ops.object.armature_add();rig=bpy.context.object;rig.name='BrambleGolem_Rig'
bpy.ops.object.mode_set(mode='EDIT')
rig.data.edit_bones.remove(rig.data.edit_bones[0])
def bone(name,head,tail,parent=None):
    b=rig.data.edit_bones.new(name);b.head=head;b.tail=tail
    if parent:b.parent=rig.data.edit_bones[parent]
bone('root',(0,0,.6),(0,0,1.2))
bone('pelvis',(0,0,1.2),(0,0,2.2),'root')
bone('spine',(0,0,2.2),(0,0,4.4),'pelvis')
bone('neck',(0,0,4.4),(0,0,5.0),'spine')
bone('head',(0,0,5.0),(0,-.2,6.4),'neck')
bone('core',(0,-.7,3.5),(0,-.7,4.1),'spine')
for side,label in [(-1,'L'),(1,'R')]:
    bone('shoulder_'+label,(side*1.55,0,4.5),(side*2.65,0,4.2),'spine')
    bone('arm_'+label+'_upper',(side*2.65,0,4.2),(side*3.20,0,2.7),'shoulder_'+label)
    bone('arm_'+label+'_lower',(side*3.20,0,2.7),(side*3.25,-.15,1.3),'arm_'+label+'_upper')
    bone('hand_'+label,(side*3.25,-.15,1.3),(side*3.25,-.3,.7),'arm_'+label+'_lower')
    bone('leg_'+label+'_upper',(side*.85,0,1.7),(side*1.0,0,.8),'pelvis')
    bone('leg_'+label+'_lower',(side*1.0,0,.8),(side*1.0,-.18,.35),'leg_'+label+'_upper')
    bone('foot_'+label,(side*1.0,-.18,.35),(side*1.0,-1.1,.28),'leg_'+label+'_lower')
bpy.ops.object.mode_set(mode='OBJECT')
rig.show_in_front=True

def bind(o,bone_name):
    g=o.vertex_groups.new(name=bone_name);g.add(list(range(len(o.data.vertices))),1,'REPLACE')
    o.parent=rig;mod=o.modifiers.new('Articulated by Golem bones','ARMATURE');mod.object=rig
    return o
def rock(name,loc,scale,mat,bone_name,subdiv=2,seed=0):
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=subdiv,radius=1,location=loc)
    o=bpy.context.object;o.name=name;o.scale=scale
    for v in o.data.vertices:
        direction=v.co.normalized();noise=1+.10*math.sin(v.index*8.1+seed)+.05*math.cos(v.index*3.7+seed)
        v.co*=noise
    o.data.materials.append(mat)
    return bind(o,bone_name)
def root_mesh(name,points,radii,mat,bone_name):
    pts=[Vector(p) for p in points];n=9;verts=[];faces=[]
    for i,p in enumerate(pts):
        tangent=(pts[min(i+1,len(pts)-1)]-pts[max(i-1,0)]).normalized()
        ax=tangent.cross(Vector((0,1,0)))
        if ax.length<.01:ax=tangent.cross(Vector((1,0,0)))
        ax.normalize();by=tangent.cross(ax).normalized()
        for j in range(n):
            a=2*math.pi*j/n;verts.append(tuple(p+(ax*math.cos(a)+by*math.sin(a))*radii[i]))
    for i in range(len(pts)-1):
        for j in range(n):faces.append((i*n+j,i*n+(j+1)%n,(i+1)*n+(j+1)%n,(i+1)*n+j))
    mesh=bpy.data.meshes.new(name);mesh.from_pydata(verts,[],faces);mesh.update()
    o=bpy.data.objects.new(name,mesh);bpy.context.collection.objects.link(o);o.data.materials.append(mat)
    return bind(o,bone_name)

# 70/30 silhouette: huge shoulder canopy over compact legs; asymmetric crown.
rock('central bark torso',(0,0,3.25),(1.65,.98,2.0),bark,'spine',3)
rock('pelvic granite',(0,.15,1.7),(1.35,.89,.78),granite,'pelvis')
rock('left granite shoulder',(-1.7,-.08,4.45),(1.35,1.18,1.12),granite,'shoulder_L',3,1)
rock('right granite shoulder',(1.8,-.05,4.52),(1.48,1.12,1.04),granite,'shoulder_R',3,3)
rock('recessed carved skull',(0,-.50,5.18),(1.15,.68,1.0),granite,'head',3)
rock('heavy sculpted brow',(0,-1.04,5.50),(1.09,.33,.23),stone_light,'head')
rock('chin and jaw',(0,-1.10,4.60),(.76,.45,.30),stone_light,'head')
for side,label in [(-1,'L'),(1,'R')]:
    rock('deep eye socket '+label,(side*.49,-1.11,5.26),(.34,.19,.35),socket,'head')
    rock('emerald eye '+label,(side*.49,-1.24,5.28),(.15,.10,.18),jade,'head',2)
    rock('cheek stone '+label,(side*.83,-.81,4.87),(.49,.43,.33),stone_light,'head')
    rock('upper stone arm '+label,(side*2.95,-.02,3.32),(.70,.72,1.10),granite,'arm_'+label+'_upper',3)
    rock('bark elbow '+label,(side*3.20,-.07,2.54),(.64,.66,.62),bark,'arm_'+label+'_lower')
    rock('massive stone forearm '+label,(side*3.37,-.20,1.83),(.83,.83,1.04),granite,'arm_'+label+'_lower',3)
    rock('root knuckle palm '+label,(side*3.37,-.36,1.02),(.89,.68,.49),bark,'hand_'+label)
    for j in range(4):
        x=side*(2.82+j*.37)
        root_mesh('articulated finger '+label+str(j),[(x,-.61,1.09),(x,-.81,.72),(x,-1.0,.52)],[.17,.15,.07],bark_light,'hand_'+label)
    rock('weight-bearing thigh '+label,(side*1.0,.14,1.04),(.76,.74,.81),granite,'leg_'+label+'_upper',3)
    rock('root shin '+label,(side*1.0,-.07,.51),(.62,.59,.56),bark,'leg_'+label+'_lower')
    rock('broad stable foot '+label,(side*1.0,-.68,.24),(.75,1.22,.31),granite,'foot_'+label,3)
    for j in range(3):
        root_mesh('toe '+label+str(j),[(side*(.6+j*.4),-1.15,.26),(side*(.6+j*.4),-1.65,.20)],[.19,.055],bark_light,'foot_'+label)
    root_mesh('living upper arm tendon '+label,[(side*1.5,.62,4.2),(side*2.33,.62,3.7),(side*2.99,.48,3.10)],[.30,.25,.16],bark,'arm_'+label+'_upper')
    root_mesh('living lower arm tendon '+label,[(side*3.17,.54,2.8),(side*3.34,.58,1.9),(side*3.25,.4,1.22)],[.23,.19,.12],bark,'arm_'+label+'_lower')
rock('embedded core cavity',(0,-1.02,3.43),(.69,.33,.88),socket,'spine',3)
rock('heartstone crystal',(0,-1.20,3.47),(.48,.27,.62),jade,'core',3)
for j in range(5):
    x=(j-2)*.53
    root_mesh('chest binding root '+str(j),[(x,-.84,4.36),(x*.75,-1.12,3.84),(x*.85,-1.05,2.72)],[.15,.18,.09],bark_light,'spine')
for j in range(11):
    x=(j-5)*.39
    if abs(x)>2.0:continue
    rock('uneven moss '+str(j),(x,.22,5.18+random.uniform(-.08,.19)),(.26,.33,.17),moss,'spine',1,j)
for j in range(5):
    x=random.uniform(-1.5,1.5);y=random.uniform(.6,.9)
    root_mesh('ancient back root '+str(j),[(x,y,4.7),(x*1.18,y+.21,3.8),(x*1.09,y+.36,2.7)],[.17,.22,.06],bark,'spine')

FPS=30
CLIPS={'emerge':90,'idle_breath':72,'walk':40,'turn':24,'roar':60,'punch_l':36,'punch_r':36,'punch_heavy':48,'ground_slam':60,'root_eruption':55,'rock_throw':50,'hit_react':20,'stagger':35,'enrage':70,'defeat':90}
rig.animation_data_create()
def pose(clip,t):
    P={b.name:(0,0,0) for b in rig.pose.bones};L={b.name:(0,0,0) for b in rig.pose.bones}
    pulse=math.sin(t*math.tau)
    P['core']=(0,pulse*.12,0)
    if clip=='idle_breath':P['spine']=(pulse*.025,0,pulse*.025)
    elif clip=='walk':
        L['root']=(0,-t*.7,abs(math.sin(t*math.tau*2))*.09)
        for s,phase in [('L',0),('R',math.pi)]:
            q=math.sin(t*math.tau+phase)
            P['leg_'+s+'_upper']=(q*.32,0,0);P['leg_'+s+'_lower']=(max(0,-q)*.33,0,0)
            P['arm_'+s+'_upper']=(-q*.16,0,0)
    elif clip in ('punch_l','punch_r','punch_heavy','ground_slam','root_eruption','rock_throw'):
        a=min(1,max(0,(t-.15)/.32));strike=max(0,1-abs((t-.56)/.13))
        for s in (('L','R') if clip in ('punch_heavy','ground_slam','root_eruption') else ('L',) if clip=='punch_l' else ('R',)):
            P['arm_'+s+'_upper']=(-.85*a+1.25*strike,0,(1 if s=='L' else -1)*(.18*a))
            P['arm_'+s+'_lower']=(-.28*a-.75*strike,0,0)
        P['spine']=(.12*a-.35*strike,0,0)
        if clip=='rock_throw':P['head']=(-.1*a,0,0)
    elif clip=='emerge':L['root']=(0,0,-2.2*(1-t)**2);P['spine']=(.30*(1-t),0,0)
    elif clip=='roar':P['head']=(-.20*math.sin(t*math.pi),0,0);P['spine']=(-.12*math.sin(t*math.pi),0,0)
    elif clip=='turn':P['root']=(0,0,.45*t)
    elif clip=='hit_react':P['spine']=(.32*math.sin(t*math.pi),0,0)
    elif clip=='stagger':P['spine']=(.18*math.sin(t*math.pi*3),0,.12*math.sin(t*math.pi))
    elif clip=='enrage':P['head']=(-.14*math.sin(t*math.pi),0,0);P['spine']=(0,0,.09*math.sin(t*math.tau*3))
    elif clip=='defeat':P['spine']=(min(1,t*2)*.85,0,0);L['root']=(0,0,-1.8*t)
    return P,L
for clip,frames in CLIPS.items():
    act=bpy.data.actions.new(clip);rig.animation_data.action=act
    for frame in sorted(set((1,round(frames*.25),round(frames*.5),round(frames*.75),frames))):
        t=(frame-1)/max(1,frames-1);P,L=pose(clip,t)
        for name,b in rig.pose.bones.items():
            b.rotation_mode='XYZ';b.rotation_euler=P[name];b.location=L[name]
            b.keyframe_insert('rotation_euler',frame=frame);b.keyframe_insert('location',frame=frame)
    act.use_fake_user=True
rig.animation_data.action=bpy.data.actions.get('idle_breath')
scene=bpy.context.scene;scene.frame_set(1);scene.render.fps=FPS
bpy.ops.object.camera_add(location=(12,-20,10));cam=bpy.context.object;cam.rotation_euler=(Vector((0,0,3))-cam.location).to_track_quat('-Z','Y').to_euler();cam.data.type='ORTHO';cam.data.ortho_scale=11;scene.camera=cam
bpy.ops.object.light_add(type='AREA',location=(3,-8,11));bpy.context.object.data.energy=1150;bpy.context.object.data.size=7
scene.render.engine='BLENDER_EEVEE';scene.render.resolution_x=850;scene.render.resolution_y=850
scene.render.image_settings.file_format='PNG';scene.render.filepath=str(OUT/'bramble_three_quarter.png')
bpy.ops.wm.save_as_mainfile(filepath=str(OUT/'BrambleGolem.blend'))
bpy.ops.render.render(write_still=True)
for name,frame in [('ground_slam',round(CLIPS['ground_slam']*.55)),('walk',round(CLIPS['walk']*.5)),('defeat',CLIPS['defeat'])]:
    rig.animation_data.action=bpy.data.actions[name];scene.frame_set(frame);scene.render.filepath=str(OUT/(name+'_pose.png'));bpy.ops.render.render(write_still=True)
rig.animation_data.action=bpy.data.actions['idle_breath'];scene.frame_set(1)
bpy.ops.object.select_all(action='DESELECT')
for o in bpy.context.scene.objects:
    if o.type=='MESH' or o==rig:o.select_set(True)
bpy.context.view_layer.objects.active=rig
bpy.ops.export_scene.gltf(filepath=str(OUT/'BrambleGolem.glb'),export_format='GLB',use_selection=True,export_animations=True,export_animation_mode='ACTIONS')
total=0
for o in bpy.context.scene.objects:
    if o.type=='MESH':o.data.calc_loop_triangles();total+=len(o.data.loop_triangles)
report={'mesh_triangles_before_modifiers':total,'bones':len(rig.data.bones),'actions':{k:v for k,v in CLIPS.items()},'renders':['bramble_three_quarter.png','ground_slam_pose.png','walk_pose.png','defeat_pose.png'],'note':'Offline articulated draft; Blender export and Roblox playback need validation'}
(OUT/'validation.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
print('BRAMBLE_BUILD',json.dumps(report))
