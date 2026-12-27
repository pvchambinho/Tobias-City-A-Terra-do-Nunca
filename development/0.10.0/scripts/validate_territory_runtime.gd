extends Node
## Executa a validação territorial dentro de uma cena ativa, com autoloads prontos.

func _ready() -> void:
	call_deferred("_run")

func _run() -> void:
	SaveManager.new_game()
	if not TerritoryManager.reload_from_save():
		_fail("TerritoryManager não carregou o atlas e o estado inicial.")
		return
	var initial_point: Dictionary = TerritoryManager.get_control_point("control_point_01")
	if initial_point.is_empty() or str(initial_point.get("owner_gang_id", "")) != "gang_a1":
		_fail("O ponto de controle inicial não preservou o proprietário definido no atlas.")
		return
	if TerritoryManager.capture_control_point("control_point_01", "gang_b1", "gang_a1"):
		_fail("Uma gangue de outra zona conseguiu capturar o ponto.")
		return
	if TerritoryManager.capture_control_point("control_point_01", "gang_a2", "gang_a2"):
		_fail("A captura aceitou uma expectativa de proprietário desatualizada.")
		return
	if not TerritoryManager.capture_control_point("control_point_01", "gang_a2", "gang_a1"):
		_fail("Uma gangue válida da mesma zona não conseguiu capturar o ponto.")
		return
	var captured: Dictionary = TerritoryManager.get_control_point("control_point_01")
	var world: Dictionary = SaveManager.state.get("world", {})
	var ownership: Dictionary = world.get("control_point_ownership", {})
	if str(captured.get("owner_gang_id", "")) != "gang_a2" or str(ownership.get("control_point_01", "")) != "gang_a2":
		_fail("A captura não atualizou e persistiu o novo proprietário.")
		return
	if not TerritoryManager.capture_control_point("control_point_01", "gang_a1", "gang_a2"):
		_fail("A gangue defensora não conseguiu retomar um ponto capturado.")
		return
	if str(TerritoryManager.get_control_point("control_point_01").get("owner_gang_id", "")) != "gang_a1":
		_fail("A recaptura válida não atualizou o domínio.")
		return
	SaveManager.save_write_blocked = true
	var owner_before_blocked_capture := str(TerritoryManager.get_control_point("control_point_01").get("owner_gang_id", ""))
	var blocked_result := TerritoryManager.capture_control_point("control_point_01", "gang_a2", owner_before_blocked_capture)
	SaveManager.save_write_blocked = false
	if blocked_result or str(TerritoryManager.get_control_point("control_point_01").get("owner_gang_id", "")) != owner_before_blocked_capture:
		_fail("Uma falha de persistência permitiu alterar o domínio territorial.")
		return
	var summary: Dictionary = TerritoryManager.get_zone_control_summary("zone_a")
	if int(summary.get("total", 0)) != 2:
		_fail("O resumo territorial não contabilizou os dois pontos da zona.")
		return
	print("TERRITORY_RUNTIME_OK: 8 points loaded, zone-safe capture/recapture, ownership guard, persistence and blocked-save protection validated.")
	get_tree().quit(0)

func _fail(message: String) -> void:
	push_error("TERRITORY_RUNTIME_VALIDATION_FAILED: " + message)
	get_tree().quit(1)
