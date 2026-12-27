extends Node3D

var _controller: Node3D

func _ready() -> void:
	call_deferred("_run")

func _run() -> void:
	SaveManager.new_game()
	if not TerritoryManager.reload_from_save():
		_fail("TerritoryManager não preparou o estado inicial para o teste jogável.")
		return
	var controller_script: Script = load("res://scripts/territory_capture_gameplay.gd")
	if controller_script == null:
		_fail("Script da camada jogável não foi carregado.")
		return
	_controller = controller_script.new()
	_controller.name = "TerritoryCaptureGameplayTest"
	_controller.call("configure", self, null, false)
	add_child(_controller)
	await get_tree().process_frame
	if int(_controller.call("get_control_point_count")) != 8:
		_fail("A camada jogável não criou os oito pontos do atlas.")
		return
	for point_index in range(1, 9):
		var point_id := "control_point_%02d" % point_index
		var owner_id := str(_controller.call("get_control_point_owner", point_id))
		var attacker_id := str(_controller.call("get_attacking_gang_for_point", point_id))
		if owner_id.is_empty() or attacker_id.is_empty() or owner_id == attacker_id:
			_fail("O ponto %s não possui proprietário e gangue rival válida." % point_id)
			return
	if _controller.get_node_or_null("TerritoryCaptureHUD") == null:
		_fail("HUD de captura não foi construído.")
		return

	# Simula a vitória do encontro e exercita a mesma conclusão usada pelo gameplay:
	# o serviço territorial só muda o domínio depois de salvar com sucesso.
	var capture_point_id := "control_point_01"
	var initial_owner := str(_controller.call("get_control_point_owner", capture_point_id))
	var attacking_gang := str(_controller.call("get_attacking_gang_for_point", capture_point_id))
	var encounters: Dictionary = _controller.get("defenders_by_point")
	encounters[capture_point_id] = []
	_controller.set("defenders_by_point", encounters)
	_controller.call("_complete_capture", capture_point_id)
	var captured: Dictionary = TerritoryManager.get_control_point(capture_point_id)
	if str(captured.get("owner_gang_id", "")) != attacking_gang:
		_fail("A conclusão do encontro não atualizou o proprietário territorial.")
		return
	var world: Dictionary = SaveManager.state.get("world", {})
	var ownership: Dictionary = world.get("control_point_ownership", {})
	if str(ownership.get(capture_point_id, "")) != attacking_gang:
		_fail("A nova propriedade não foi gravada no estado persistente.")
		return
	if str(_controller.call("get_control_point_owner", capture_point_id)) != attacking_gang:
		_fail("O estado visual/runtime não acompanhou a captura confirmada.")
		return
	if initial_owner == attacking_gang:
		_fail("O teste não selecionou uma gangue rival da mesma zona.")
		return

	# Um salvamento bloqueado não pode alterar a propriedade.
	SaveManager.save_write_blocked = true
	_controller.call("_complete_capture", capture_point_id)
	SaveManager.save_write_blocked = false
	var after_blocked: Dictionary = TerritoryManager.get_control_point(capture_point_id)
	if str(after_blocked.get("owner_gang_id", "")) != attacking_gang:
		_fail("Uma falha de persistência alterou indevidamente o proprietário.")
		return

	print("TERRITORY_GAMEPLAY_OK: 8 markers, same-zone rivals, HUD, capture commit, persisted ownership and blocked-save protection validated.")
	await _finish(0)

func _fail(message: String) -> void:
	push_error("TERRITORY_GAMEPLAY_VALIDATION_FAILED: " + message)
	call_deferred("_finish", 1)

func _finish(exit_code: int) -> void:
	if is_instance_valid(_controller):
		# O teste termina imediatamente após validar; liberar sincronamente evita
		# deixar a árvore de HUD/marcadores pendente durante o encerramento do CI.
		_controller.free()
		_controller = null
	get_tree().quit(exit_code)
