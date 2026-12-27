extends SceneTree

const PILOT_SCENE := "res://scenes/zone_east_foundry_facade_pilot.tscn"

func _initialize() -> void:
    call_deferred("_run_validation")

func _run_validation() -> void:
    var packed: PackedScene = load(PILOT_SCENE)
    if packed == null:
        _fail("Pilot scene could not be loaded.")
        return
    var pilot := packed.instantiate()
    root.add_child(pilot)
    await physics_frame

    var visual := pilot.get_node_or_null("Visual")
    var collision := pilot.get_node_or_null("Collision")
    if visual == null or collision == null:
        _fail("Visual or StaticBody3D collision wrapper is missing.", pilot)
        return
    if visual.find_children("*", "MeshInstance3D", true, false).is_empty():
        _fail("Imported GLB contains no MeshInstance3D.", pilot)
        return

    var shapes := collision.get_children().filter(func(node): return node is CollisionShape3D)
    if shapes.size() != 4:
        _fail("Expected four explicit collision volumes; found %d." % shapes.size(), pilot)
        return

    var space: PhysicsDirectSpaceState3D = pilot.get_world_3d().direct_space_state
    var doorway_query: PhysicsPointQueryParameters3D = PhysicsPointQueryParameters3D.new()
    doorway_query.position = Vector3(0.0, 1.2, 3.0)
    doorway_query.collide_with_areas = false
    doorway_query.collide_with_bodies = true
    var doorway_hits: Array[Dictionary] = space.intersect_point(doorway_query, 8)
    if not doorway_hits.is_empty():
        _fail("Central pedestrian entrance is blocked by collision.", pilot)
        return

    var wall_query: PhysicsPointQueryParameters3D = PhysicsPointQueryParameters3D.new()
    wall_query.position = Vector3(-4.5, 1.2, 3.0)
    wall_query.collide_with_areas = false
    wall_query.collide_with_bodies = true
    var wall_hits: Array[Dictionary] = space.intersect_point(wall_query, 8)
    if wall_hits.is_empty():
        _fail("Facade wing collision did not register.", pilot)
        return

    print("ZONE_EAST_FACADE_PILOT_OK: GLB imported, 4 collision volumes active, entrance clear, facade wing blocks movement.")
    pilot.queue_free()
    await process_frame
    quit(0)

func _fail(message: String, pilot: Node = null) -> void:
    push_error("ZONE_EAST_FACADE_PILOT_FAILED: " + message)
    if pilot != null and is_instance_valid(pilot):
        pilot.free()
    quit(1)
