"""Original grey anatomical studies; Blender background, no network or source overwrite."""
import bpy, math, json
from pathlib import Path
from mathutils import Vector
OUT=Path(__file__).resolve().parent

def mat(name,c):
    m=bpy.data.materials.new(name); m.diffuse_color=(*c,1); return m

def loft(name,rows,material):
    # Planar cheek/muzzle cross sections, rather than spherical cranial masses.
    ring=[(0,1),(.48,.96),(.86,.66),(1,.22),(.96,-.36),(.65,-.83),(0,-1),(-.65,-.83),(-.96,-.36),(-1,.22),(-.86,.66),(-.48,.96)]
    verts=[(x*w,y,z+h*q) for y,w,h,z in rows for x,q in ring]; n=len(ring)
    faces=[(i*n+j,i*n+(j+1)%n,(i+1)*n+(j+1)%n,(i+1)*n+j) for i in range(len(rows)-1) for j in range(n)]
    faces.extend([tuple(reversed(range(n))),tuple((len(rows)-1)*n+j for j in range(n))])
    mesh=bpy.data.meshes.new(name); mesh.from_pydata(verts,[],faces); mesh.update()
    o=bpy.data.objects.new(name,mesh); bpy.context.collection.objects.link(o); o.data.materials.append(material)
    for p in mesh.polygons:p.use_smooth=True
    sub=o.modifiers.new('Controlled anatomical smoothing','SUBSURF');sub.levels=1
    return o

def sweep(name,pts,radii,material):
    c=bpy.data.curves.new(name,'CURVE'); c.dimensions='3D';c.resolution_u=5;c.bevel_depth=1;c.bevel_resolution=2;c.use_fill_caps=True
    sp=c.splines.new('BEZIER');sp.bezier_points.add(len(pts)-1)
    for p,co,r in zip(sp.bezier_points,pts,radii):p.co=co;p.radius=r;p.handle_left_type='AUTO';p.handle_right_type='AUTO'
    o=bpy.data.objects.new(name,c);bpy.context.collection.objects.link(o);o.data.materials.append(material);return o

def eye(name,loc,scale,material):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=16,ring_count=8,location=loc)
    o=bpy.context.object;o.name=name;o.scale=scale;o.data.materials.append(material)
    for p in o.data.polygons:p.use_smooth=True
    return o

STUDIES={'A_imperial':{'width':1.15,'length':1.0,'brow':.20,'horn':1.0,'chin':.38},'B_celestial':{'width':.88,'length':1.25,'brow':.12,'horn':1.35,'chin':.23},'C_guardian':{'width':1.05,'length':.88,'brow':.27,'horn':.85,'chin':.49}}
reports={}
for key,cfg in {'C_refined':STUDIES['C_guardian']}.items():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    grey=mat('Sculpt clay',(.48,.49,.48));horn=mat('Horn clay',(.40,.41,.40));shadow=mat('Socket and mouth recess',(.075,.08,.075));iris=mat('Eye clay',(.22,.23,.20));tooth=mat('Tooth clay',(.68,.68,.64))
    w,l=cfg['width'],cfg['length']
    rows=[(1.4,.50,.50,-.04),(.9,.67,.49,.10),(.2,.86,.50,.18),(-.45,1.03,.49,.16),(-1.05,.72,.38,.10),(-1.7,.66,.34,-.05),(-2.5,.60,.28,-.13),(-2.85,.55,.24,-.15),(-3,.38,.17,-.15)]
    loft('Continuous cranial and nasal planes',[(y*l,x*w,h,z) for y,x,h,z in rows],grey)
    jaw=loft('Lower jaw and ramus',[(.55,.73*w,.22,-.48),(-.1,.88*w,cfg['chin'],-.62),(-.9,.71*w,.24,-.72),(-1.8*l,.57*w,.18,-.73),(-2.8*l,.45*w,.12,-.67)],grey)
    loft('Mouth cavity',[(.2,.66*w,.20,-.39),(-1.0,.64*w,.12,-.46),(-2.7*l,.42*w,.07,-.48)],shadow)
    loft('Nasal bridge',[(.12,.32*w,.16,.82),(-.85*l,.30*w,.12,.59),(-2.65*l,.22*w,.11,.20)],grey)
    for s in (-1,1):
        # Shallow eyes set into broad sockets; upper brow gives expression.
        x=s*1.035*w;y=-.63*l
        eye('Recessed orbit',(x,y,.38),(.10,.37,.22),shadow)
        eye('Small inset eye',(x+s*.015,y-.06,.39),(.105,.20,.10),iris)
        sweep('Supraorbital ridge',[(s*.88*w,-.12*l,.70),(s*1.13*w,-.56*l,.66),(s*.91*w,-1.02*l,.53)],[.16,cfg['brow'],.07],grey)
        sweep('Lower eyelid',[(s*1.01*w,-.25*l,.26),(s*1.13*w,-.60*l,.24),(s*.94*w,-.96*l,.29)],[.055,.075,.035],grey)
        sweep('Angular cheek arch',[(s*.95*w,.40,.04),(s*1.16*w,-.13,-.16),(s*.79*w,-1.18*l,-.38)],[.24,.25,.08],grey)
        eye('Nostril recess',(s*.48*w,-2.69*l,.04),(.13,.23,.09),shadow)
        sweep('Nostril rim',[(s*.42*w,-2.91*l,.05),(s*.59*w,-2.66*l,.17),(s*.43*w,-2.43*l,.13)],[.055,.09,.045],grey)
        # Closed facial margins support the separate jaw; teeth sit inside them.
        sweep('Upper lip',[(s*.88*w,-1.0*l,-.30),(s*.62*w,-1.85*l,-.39),(s*.42*w,-2.86*l,-.36)],[.07,.065,.04],grey)
        for k in range(7):
            y=(-1.05-k*.24)*l;x=s*(.71-.046*k)*w
            length=.27 if k in (0,4) else .13
            sweep('Upper tooth',[(x,y,-.34),(x*.99,y-.03,-.34-length)],[.065,.006],tooth)
        for k in range(6):
            y=(-1.12-k*.26)*l;x=s*(.68-.045*k)*w
            sweep('Lower tooth',[(x,y,-.66),(x,y+.025,-.52)],[.05,.005],tooth)
        h=cfg['horn']
        sweep('Seated antler',[(s*.74*w,.38,.65),(s*.95*w,.80,1.23),(s*1.04*w,1.37,1.83*h),(s*1.17*w,1.80,2.17*h)],[.23,.19,.11,.008],horn)
        for j in range(3):
            sweep('Antler branch',[(s*(.88+.07*j)*w,.72+.27*j,1.15+.28*j),(s*(1.36+.10*j)*w,1.0+.3*j,1.42+.3*j),(s*(1.48+.13*j)*w,1.34+.3*j,1.74+.33*j)],[.13-.02*j,.07,.006],horn)
        sweep('Lip whisker',[(s*.48*w,-2.65*l,-.16),(s*1.16*w,-2.6*l,-.15),(s*1.9*w,-2.0*l,.08),(s*2.20*w,-.8*l,.25)],[.085,.065,.035,.004],grey)
        for k in range(5):
            root=(s*(.80-.07*k)*w,.13+k*.23,.13-k*.10)
            sweep('Layered temporal mane',[root,(root[0]+s*.25,root[1]+.5,root[2]-.05),(root[0]+s*.37,root[1]+1.0,root[2]+.25)],[.21,.16,.006],grey)
    scene=bpy.context.scene
    bpy.ops.object.camera_add();camera=bpy.context.object;scene.camera=camera;camera.data.type='ORTHO';camera.data.ortho_scale=7.8
    scene.render.engine='BLENDER_WORKBENCH';scene.display.shading.color_type='MATERIAL';scene.display.shading.light='STUDIO';scene.display.shading.show_cavity=True
    scene.render.resolution_x=600;scene.render.resolution_y=600;scene.render.resolution_percentage=100
    directory=OUT/key;directory.mkdir(exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=str(directory/'head.blend'))
    for view,pos in [('front',(0,-12,2)),('side',(12,0,2)),('three_quarter',(9,-12,6))]:
        camera.location=pos;camera.rotation_euler=(Vector((0,-.5,.45))-camera.location).to_track_quat('-Z','Y').to_euler()
        scene.render.filepath=str(directory/(view+'.png'));bpy.ops.render.render(write_still=True)
    dg=bpy.context.evaluated_depsgraph_get();count=0
    for ob in list(scene.objects):
        if ob.type in ('MESH','CURVE'):
            ev=ob.evaluated_get(dg);me=ev.to_mesh();me.calc_loop_triangles();count+=len(me.loop_triangles);ev.to_mesh_clear()
    reports[key]={'triangles_evaluated':count,'parameters':cfg,'status':'anatomical study; no UV/rig acceptance'}
(OUT/'refined_head_report.json').write_text(json.dumps(reports,indent=2))
print('HEAD_STUDIES_COMPLETE',json.dumps(reports))
