import bpy
import bmesh
import math
from pathlib import Path

OUT = Path(__file__).resolve().parent / "zone_east_foundry_facade.glb"
bpy.ops.object.select_all(action="SELECT")
bpy.ops.object.delete(use_global=False)

def material(name, color, metallic=0.0, roughness=0.72, emission=None):
    m = bpy.data.materials.new(name)
    m.diffuse_color = (*color, 1.0)
    m.use_nodes = True
    p = m.node_tree.nodes.get("Principled BSDF")
    p.inputs["Base Color"].default_value = (*color, 1.0)
    p.inputs["Metallic"].default_value = metallic
    p.inputs["Roughness"].default_value = roughness
    if emission:
        emission_input = p.inputs.get("Emission Color") or p.inputs.get("Emission")
        if emission_input is not None:
            emission_input.default_value = (*emission, 1.0)
        strength_input = p.inputs.get("Emission Strength")
        if strength_input is not None:
            strength_input.default_value = 1.35
    return m

CONCRETE = material("Leste | oxidized mineral concrete", (0.16, 0.19, 0.20), 0.08, 0.9)
LIGHT = material("Leste | faded warm plaster", (0.42, 0.36, 0.27), 0.0, 0.92)
DARK = material("Leste | graphite steel", (0.025, 0.038, 0.045), 0.72, 0.36)
STEEL = material("Leste | worn brushed metal", (0.27, 0.31, 0.30), 0.76, 0.4)
GLASS = material("Leste | smoked teal glazing", (0.012, 0.075, 0.082), 0.48, 0.18)
AMBER = material("Leste | foundry amber light", (0.9, 0.31, 0.045), 0.15, 0.28, (0.9, 0.24, 0.025))
CYAN = material("Leste | signal cyan", (0.015, 0.48, 0.57), 0.2, 0.3, (0.015, 0.38, 0.48))
RUST = material("Leste | oxidized copper", (0.36, 0.105, 0.045), 0.58, 0.68)

def cube(name, loc, size, mat, bevel=0.025):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc)
    o = bpy.context.object
    o.name = name
    o.dimensions = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    o.data.materials.append(mat)
    if bevel:
        b = o.modifiers.new("Small manufactured edge", "BEVEL")
        b.width = bevel
        b.segments = 2
        return o

def cylinder(name, loc, radius, depth, mat, rotation=(0,0,0)):
    # Blender 3.0.1 cannot evaluate Weighted Normal without Auto Smooth; bevel geometry is sufficient.
    bpy.ops.mesh.primitive_cylinder_add(vertices=16, radius=radius, depth=depth, location=loc, rotation=rotation)
    o = bpy.context.object
    o.name = name
    o.data.materials.append(mat)
    b = o.modifiers.new("Edge bevel", "BEVEL")
    b.width = 0.018
    b.segments = 2
    return o

# Original Leste-zone commercial/residential facade. Front is -Y; dimensions 12 x 5.6 x 9.2 m.
# The ground-floor central portal is intentionally open for the Godot collision wrapper.
cube("Leste | rear structural wall", (0, 2.45, 4.55), (12.0, 0.65, 9.1), CONCRETE, 0.06)
cube("Leste | left structural pier", (-5.45, 0, 4.55), (1.1, 5.6, 9.1), CONCRETE, 0.06)
cube("Leste | right structural pier", (5.45, 0, 4.55), (1.1, 5.6, 9.1), CONCRETE, 0.06)
cube("Leste | upper facade slab", (0, 0, 6.75), (12.0, 5.6, 4.9), CONCRETE, 0.06)
cube("Leste | ground plinth", (0, -2.84, 0.28), (12.1, 0.22, 0.56), DARK)
cube("Leste | upper cornice", (0, -2.91, 9.0), (12.25, 0.28, 0.36), STEEL)

# Shop bays to either side of the open central entrance.
for x in (-3.55, 3.55):
    cube("Leste | shop window frame", (x, -2.91, 1.85), (3.0, 0.18, 2.75), STEEL)
    cube("Leste | smoked shop glazing", (x, -3.015, 1.85), (2.72, 0.035, 2.48), GLASS)
    cube("Leste | shop sill", (x, -3.08, 0.48), (3.12, 0.32, 0.16), RUST)
    cube("Leste | amber shop header", (x, -3.08, 3.30), (2.75, 0.08, 0.075), AMBER)
    for dx in (-1.35, 1.35):
        cube("Leste | storefront mullion", (x+dx, -3.07, 1.85), (0.075, 0.09, 2.6), STEEL)

# Portal frame and recessed canopy keep a clear 2.6 m pedestrian opening.
for x in (-1.62, 1.62):
    cube("Leste | entrance portal column", (x, -2.98, 1.85), (0.22, 0.28, 3.7), RUST)
cube("Leste | entrance lintel", (0, -2.98, 3.68), (3.48, 0.28, 0.24), STEEL)
cube("Leste | entrance canopy", (0, -3.42, 3.92), (4.1, 1.0, 0.18), DARK)
cube("Leste | canopy light", (0, -3.45, 3.81), (3.25, 0.72, 0.035), AMBER, 0.012)
cube("Leste | threshold left guide", (-1.35, -3.18, 0.08), (0.32, 0.75, 0.12), CYAN)
cube("Leste | threshold right guide", (1.35, -3.18, 0.08), (0.32, 0.75, 0.12), CYAN)

# Repeated upper-floor windows, balconies and service details.
for floor, z in enumerate((5.55, 7.75), start=1):
    for x in (-4.0, -1.35, 1.35, 4.0):
        cube("Leste | upper window frame", (x, -2.91, z), (1.72, 0.16, 1.42), DARK)
        cube("Leste | upper smoked glass", (x, -3.01, z), (1.48, 0.035, 1.18), GLASS)
        cube("Leste | window crossbar", (x, -3.055, z), (1.5, 0.035, 0.055), STEEL)
        cube("Leste | balcony slab", (x, -3.28, z-0.84), (1.95, 0.72, 0.13), DARK)
        cube("Leste | balcony rail", (x, -3.62, z-0.48), (1.88, 0.07, 0.62), STEEL)
        for dx in (-0.72, -0.24, 0.24, 0.72):
            cube("Leste | balcony baluster", (x+dx, -3.62, z-0.48), (0.035, 0.07, 0.58), RUST, 0.008)
        cube("Leste | window signal", (x, -3.08, z+0.79), (0.72, 0.045, 0.045), CYAN, 0.01)

# Zone identity sign and industrial infrastructure.
cube("Leste | identity sign backing", (0, -3.03, 4.42), (5.5, 0.24, 0.62), DARK)
cube("Leste | identity amber stripe", (0, -3.17, 4.12), (5.0, 0.04, 0.055), AMBER)
for x in (-5.7, 5.7):
    cube("Leste | vertical cyan light", (x, -3.02, 4.8), (0.075, 0.08, 6.8), CYAN, 0.012)
    cylinder("Leste | drain pipe", (x*0.91, -2.98, 4.45), 0.075, 8.0, RUST)
for z in (1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0):
    cube("Leste | side ventilation louvre", (6.03, 0.4, z), (0.08, 0.9, 0.15), STEEL, 0.012)
cube("Leste | rooftop service housing", (3.7, 1.15, 9.65), (1.45, 1.25, 0.9), STEEL)
cylinder("Leste | rooftop water tank", (-3.7, 1.1, 9.9), 0.58, 1.25, RUST)
for x in (-4.7, 4.7):
    cube("Leste | roof parapet", (x, 0.0, 9.28), (0.32, 5.7, 0.42), DARK)

# Join visual geometry into a single mesh while preserving material slots.
meshes = [o for o in bpy.context.scene.objects if o.type == "MESH"]
bpy.ops.object.select_all(action="DESELECT")
for o in meshes:
    o.select_set(True)
bpy.context.view_layer.objects.active = meshes[0]
bpy.ops.object.join()
combined = bpy.context.object
combined.name = "ZoneEastFoundryFacade_Visual"
for mod in list(combined.modifiers):
    bpy.context.view_layer.objects.active = combined
    bpy.ops.object.modifier_apply(modifier=mod.name)

# Rebuild face winding and remove degenerate edges before GLB export.
# Weighted Normal modifiers required Auto Smooth in Blender 3.0.1 and
# generated modifier errors, so bevel geometry retains valid face normals.
bm = bmesh.new()
bm.from_mesh(combined.data)
bmesh.ops.dissolve_degenerate(bm, edges=bm.edges, dist=1e-6)
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
degenerate_faces = [
    face for face in bm.faces
    if not math.isfinite(face.calc_area()) or face.calc_area() < 1e-10
]
if degenerate_faces:
    bmesh.ops.delete(bm, geom=degenerate_faces, context="FACES_ONLY")
bm.normal_update()
bm.to_mesh(combined.data)
bm.free()
combined.data.validate(verbose=True, clean_customdata=True)
combined.data.update()
for polygon in combined.data.polygons:
    if not math.isfinite(polygon.area) or polygon.area < 1e-10:
        raise RuntimeError("Degenerate polygon area in generated facade")
    if not all(math.isfinite(component) for component in polygon.normal):
        raise RuntimeError("Non-finite polygon normal in generated facade")

bpy.ops.object.select_all(action="DESELECT")
combined.select_set(True)
bpy.context.view_layer.objects.active = combined
bpy.ops.export_scene.gltf(filepath=str(OUT), export_format="GLB", use_selection=True, export_apply=True, export_materials="EXPORT")
data = OUT.read_bytes()
assert data[:4] == b"glTF" and len(data) > 50000, "GLB export failed or unexpectedly small"
print("ZONE_EAST_FACADE_GLb_OK", OUT, len(data))
