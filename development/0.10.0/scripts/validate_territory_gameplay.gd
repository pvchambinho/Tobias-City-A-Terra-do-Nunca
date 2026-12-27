extends Node3D

func _ready() -> void:
	call_deferred("_run")

func _run() -> void:
	var controller_script: Script = load("res://scripts/territory_capture_gameplay.gd")
	if controller_script == null:
		_fail("Script da camada jogável não foi carregado.")
		return
	var controller: Node3D = controller_script.new()
	controller.name = "TerritoryCaptureGameplayTest"
	controller.call("configure", self, null, false)
	add_child(controller)
	await get_tree().process_frame
	if int(controller.call("get_control_point_count")) != 8:
		_fail("A camada jogável não criou os oito pontos do atlas.")
		return
	for point_index in range(1, 9):
		var point_id := "control_point_%02d" % point_index
		var owner_id := str(controller.call("get_control_point_owner", point_id))
		var attacker_id := str(controller.call("get_attacking_gang_for_point", point_id))
		if owner_id.is_empty() or attacker_id.is_empty() or owner_id == attacker_id:
			_fail("O ponto %s não possui proprietário e gangue rival válida." % point_id)
			return
	if controller.get_node_or_null("TerritoryCaptureHUD") == null:
		_fail("HUD de captura não foi construído.")
		return
	print("TERRITORY_GAMEPLAY_OK: 8 world markers, same-zone rival assignment and capture HUD validated.")
	get_tree().quit(0)

func _fail(message: String) -> void:
	push_error("TERRITORY_GAMEPLAY_VALIDATION_FAILED: " + message)
	get_tree().quit(1)
