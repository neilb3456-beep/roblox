"""Render repeatable geometry review views from EternalGuardian.blend."""
import bpy
from mathutils import Vector
from pathlib import Path

out = Path(bpy.data.filepath).parent
scene = bpy.context.scene
scene.render.engine = "BLENDER_WORKBENCH"
scene.display.shading.color_type = "MATERIAL"
scene.display.shading.light = "STUDIO"
scene.display.shading.show_shadows = True
scene.render.resolution_x = 900
scene.render.resolution_y = 900
scene.render.resolution_percentage = 100
camera = scene.camera
camera.data.type = "ORTHO"
camera.data.ortho_scale = 35
for label, position in [
    ("three_quarter", (31,-44,29)),
    ("front", (0,-48,23)),
    ("side", (49,-4,23)),
]:
    camera.location = position
    camera.rotation_euler = (Vector((0,-1,13))-camera.location).to_track_quat("-Z","Y").to_euler()
    scene.render.filepath = str(out / f"EternalGuardian_{label}.png")
    bpy.ops.render.render(write_still=True)
    print("RENDERED", label)
