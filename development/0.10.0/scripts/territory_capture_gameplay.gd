extends Node3D
## Camada jogável de disputa territorial: interação, defesa local e captura persistente.

const ATLAS_PATH := "res://data/world/territorial_atlas.json"
const DEFENDER_SCENE := "res://scenes/raider.tscn"
const INTERACTION_RADIUS := 4.2
const CAPTURE_DURATION := 4.0
const DEFENDER_COUNT := 2

var world_root: Node3D
var player: Node3D
var input_enabled := true
var points: Dictionary = {}
var markers: Dictionary = {}
var defenders_by_point: Dictionary = {}
var progress_by_point: Dictionary = {}
var active_point_id := ""
var prompt_layer: CanvasLayer
var prompt_label: Label
var progress_bar: ProgressBar
var feedback_label: Label
var _atlas: Dictionary = {}

func configure(world: Node3D, player_node: Node3D, enable_input: bool = true) -> void:
	world_root = world
	player = player_node
	input_enabled = enable_input

func _ready() -> void:
	if world_root == null:
		world_root = get_parent() as Node3D
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player_character") as Node3D
	_load_points()
	_build_hud()
	_build_markers()

func _process(delta: float) -> void:
	if not input_enabled or not is_instance_valid(player):
		return
	var nearest_id := _find_nearest_point()
	if nearest_id != active_point_id:
		if not active_point_id.is_empty() and progress_by_point.has(active_point_id):
			if float(progress_by_point[active_point_id]) < CAPTURE_DURATION:
				progress_by_point[active_point_id] = 0.0
		active_point_id = nearest_id
		_refresh_prompt()
	if active_point_id.is_empty():
		return
	if Input.is_action_just_pressed("interact"):
		_start_or_continue_encounter(active_point_id)
	if not defenders_by_point.has(active_point_id):
		return
	var defenders: Array = defenders_by_point[active_point_id]
	if _has_living_defenders(defenders):
		progress_by_point[active_point_id] = 0.0
		progress_bar.value = 0.0
		prompt_label.text = "ELIMINE A PATRULHA DEFENSORA"
		return
	var point: Dictionary = points[active_point_id]
	var marker: Node3D = markers[active_point_id]
	if player.global_position.distance_to(marker.global_position) > INTERACTION_RADIUS:
		progress_by_point[active_point_id] = 0.0
		progress_bar.value = 0.0
		prompt_label.text = "VOLTE AO PONTO PARA CONCLUIR"
		return
	var progress := float(progress_by_point.get(active_point_id, 0.0)) + delta
	progress_by_point[active_point_id] = progress
	progress_bar.value = clampf(progress / CAPTURE_DURATION * 100.0, 0.0, 100.0)
	prompt_label.text = "CONSOLIDANDO CONTROLE TERRITORIAL"
	if progress >= CAPTURE_DURATION:
		_complete_capture(active_point_id)

func _load_points() -> void:
	var file := FileAccess.open(ATLAS_PATH, FileAccess.READ)
	if file == null:
		push_error("Atlas territorial indisponível para a camada jogável.")
		return
	var parsed = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		push_error("Atlas territorial inválido na camada jogável.")
		return
	_atlas = parsed.get("world_model", {})
	for value in _atlas.get("control_points", []):
		if value is Dictionary:
			var point: Dictionary = value.duplicate(true)
			var point_id := str(point.get("id", ""))
			var saved_point: Dictionary = TerritoryManager.get_control_point(point_id)
			if not saved_point.is_empty():
				point["owner_gang_id"] = str(saved_point.get("owner_gang_id", point.get("owner_gang_id", "")))
			points[point_id] = point

func _build_markers() -> void:
	var zone_origins := {
		"zone_a": Vector3(0.0, 0.0, -50.0),
		"zone_b": Vector3(50.0, 0.0, 0.0),
		"zone_c": Vector3(0.0, 0.0, 50.0),
		"zone_d": Vector3(-50.0, 0.0, 0.0)
	}
	for point_id in points:
		var point: Dictionary = points[point_id]
		var zone_id := str(point.get("zone_id", ""))
		if not zone_origins.has(zone_id):
			continue
		var point_number := int(str(point_id).get_slice("_", 2))
		var side := -5.5 if point_number % 2 == 1 else 5.5
		var marker := Node3D.new()
		marker.name = "CapturePoint_" + str(point_id)
		marker.position = zone_origins[zone_id] + Vector3(side, 0.0, -5.0 if point_number % 2 == 1 else 5.0)
		marker.add_to_group("territory_capture_points")
		marker.set_meta("point_id", str(point_id))
		marker.set_meta("zone_id", zone_id)
		add_child(marker)
		# O renderer dummy não possui armazenamento de malhas. Mantemos os nós e
		# suas posições para testar proximidade, mas omitimos recursos 3D no CI.
		if DisplayServer.get_name() == "headless":
			markers[str(point_id)] = marker
			continue
		var pole := MeshInstance3D.new()
		var pole_mesh := CylinderMesh.new()
		pole_mesh.top_radius = 0.055
		pole_mesh.bottom_radius = 0.075
		pole_mesh.height = 2.7
		pole.mesh = pole_mesh
		pole.position = Vector3(0.0, 1.35, 0.0)
		pole.material_override = _material(Color(0.55, 0.68, 0.78))
		marker.add_child(pole)
		var flag := MeshInstance3D.new()
		var flag_mesh := BoxMesh.new()
		flag_mesh.size = Vector3(1.0, 0.56, 0.08)
		flag.mesh = flag_mesh
		flag.position = Vector3(0.48, 2.32, 0.0)
		flag.material_override = _material(_gang_color(str(point.get("owner_gang_id", ""))))
		flag.name = "OwnerFlag"
		marker.add_child(flag)
		# Label3D usa geração de malha de texto não disponível no renderer dummy do CI.
		# No jogo normal (renderer mobile/compatibility), o rótulo permanece visível.
		if DisplayServer.get_name() != "headless":
			var label := Label3D.new()
			label.name = "CapturePointLabel"
			label.text = str(point.get("name", "PONTO")) + "\n" + _owner_name(str(point.get("owner_gang_id", "")))
			label.position = Vector3(0.0, 3.0, 0.0)
			label.font_size = 22
			label.pixel_size = 0.008
			label.outline_size = 6
			label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			label.modulate = Color(0.82, 0.94, 1.0)
			marker.add_child(label)
		markers[str(point_id)] = marker

func _build_hud() -> void:
	prompt_layer = CanvasLayer.new()
	prompt_layer.name = "TerritoryCaptureHUD"
	prompt_layer.layer = 18
	add_child(prompt_layer)
	var panel := PanelContainer.new()
	panel.name = "TerritoryCapturePanel"
	panel.position = Vector2(0.0, 0.0)
	panel.anchor_left = 0.5
	panel.anchor_right = 0.5
	panel.offset_left = -190.0
	panel.offset_right = 190.0
	panel.offset_top = 22.0
	panel.offset_bottom = 112.0
	prompt_layer.add_child(panel)
	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 5)
	panel.add_child(stack)
	prompt_label = Label.new()
	prompt_label.text = "PONTO DE CONTROLE"
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stack.add_child(prompt_label)
	progress_bar = ProgressBar.new()
	progress_bar.min_value = 0.0
	progress_bar.max_value = 100.0
	progress_bar.value = 0.0
	progress_bar.show_percentage = false
	progress_bar.custom_minimum_size = Vector2(0.0, 15.0)
	stack.add_child(progress_bar)
	feedback_label = Label.new()
	feedback_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	feedback_label.text = "APROXIME-SE DE UM PONTO TERRITORIAL"
	stack.add_child(feedback_label)
	panel.visible = false

func _find_nearest_point() -> String:
	var nearest := ""
	var nearest_distance := INTERACTION_RADIUS
	for point_id in markers:
		var marker: Node3D = markers[point_id]
		var distance := player.global_position.distance_to(marker.global_position)
		if distance <= nearest_distance:
			nearest_distance = distance
			nearest = str(point_id)
	return nearest

func _refresh_prompt() -> void:
	if not is_instance_valid(prompt_layer):
		return
	var panel := prompt_layer.get_child(0) as Control
	panel.visible = not active_point_id.is_empty()
	progress_bar.value = float(progress_by_point.get(active_point_id, 0.0)) / CAPTURE_DURATION * 100.0
	if active_point_id.is_empty():
		return
	var point: Dictionary = points[active_point_id]
	var defenders: Array = defenders_by_point.get(active_point_id, [])
	if defenders.is_empty():
		prompt_label.text = "E / INTERAGIR — DISPUTAR " + str(point.get("name", "PONTO"))
		feedback_label.text = "ELIMINE A DEFESA E MANTENHA A POSIÇÃO"
	elif _has_living_defenders(defenders):
		prompt_label.text = "PATRULHA DEFENSORA ATIVA"
		feedback_label.text = "NEUTRALIZE OS DEFENSORES"
	else:
		prompt_label.text = "PONTO DESPROTEGIDO"
		feedback_label.text = "PERMANEÇA NA ÁREA PARA CAPTURAR"

func _start_or_continue_encounter(point_id: String) -> void:
	if defenders_by_point.has(point_id):
		return
	var point: Dictionary = points[point_id]
	var owner_id := str(point.get("owner_gang_id", ""))
	var gang_name := _owner_name(owner_id)
	var packed: PackedScene = load(DEFENDER_SCENE)
	if packed == null:
		push_error("Cena de defensor territorial indisponível.")
		return
	var defenders: Array = []
	var marker: Node3D = markers[point_id]
	for index in range(DEFENDER_COUNT):
		var defender := packed.instantiate() as CharacterBody3D
		defender.name = "TerritoryDefender_%s_%02d" % [point_id, index + 1]
		defender.set("gang_id", owner_id)
		defender.set("gang_name", gang_name)
		defender.set("faction_name", _faction_name(str(point.get("zone_id", ""))))
		defender.set("gang_color", _gang_color(owner_id))
		defender.set("max_health", 65)
		defender.set("move_speed", 2.1)
		defender.set("attack_damage", 7)
		defender.set("patrol_radius", 1.2)
		defender.add_to_group("territory_point_defenders")
		defender.set_meta("control_point_id", point_id)
		world_root.add_child(defender)
		defender.global_position = marker.global_position + Vector3(-1.8 if index == 0 else 1.8, 0.0, 1.2)
		defenders.append(defender)
	defenders_by_point[point_id] = defenders
	progress_by_point[point_id] = 0.0
	prompt_label.text = "PATRULHA DE " + gang_name.to_upper()
	feedback_label.text = "ELIMINE OS DOIS DEFENSORES"
	AudioManager.play_ui_feedback()

func _has_living_defenders(defenders: Array) -> bool:
	for defender in defenders:
		if is_instance_valid(defender) and int(defender.get("health")) > 0:
			return true
	return false

func _complete_capture(point_id: String) -> void:
	var point: Dictionary = points[point_id]
	var current_owner := str(point.get("owner_gang_id", ""))
	var attacker := get_attacking_gang_for_point(point_id)
	if attacker.is_empty():
		prompt_label.text = "SEM GANGUE ALIADA NESTA ZONA"
		return
	if TerritoryManager.capture_control_point(point_id, attacker, current_owner):
		point["owner_gang_id"] = attacker
		points[point_id] = point
		progress_by_point[point_id] = CAPTURE_DURATION
		_cleanup_defenders(point_id)
		_update_marker(point_id)
		prompt_label.text = "PONTO CAPTURADO"
		feedback_label.text = "NOVO DOMÍNIO: " + _owner_name(attacker).to_upper()
		AudioManager.play_ui_feedback()
		active_point_id = ""
	else:
		progress_by_point[point_id] = 0.0
		prompt_label.text = "CAPTURA NÃO CONFIRMADA"
		feedback_label.text = "ESTADO TERRITORIAL OU SALVAMENTO BLOQUEADO"

func _cleanup_defenders(point_id: String) -> void:
	var defenders: Array = defenders_by_point.get(point_id, [])
	for defender in defenders:
		if is_instance_valid(defender):
			defender.queue_free()
	defenders_by_point.erase(point_id)

func _update_marker(point_id: String) -> void:
	var marker: Node3D = markers.get(point_id)
	if not is_instance_valid(marker):
		return
	var owner_id := str(points[point_id].get("owner_gang_id", ""))
	var flag := marker.get_node_or_null("OwnerFlag") as MeshInstance3D
	if is_instance_valid(flag):
		flag.material_override = _material(_gang_color(owner_id))
	var label := marker.get_node_or_null("CapturePointLabel") as Label3D
	if is_instance_valid(label):
		label.text = str(points[point_id].get("name", "PONTO")) + "\n" + _owner_name(owner_id)

func get_attacking_gang_for_point(point_id: String) -> String:
	if not points.has(point_id):
		return ""
	var point: Dictionary = points[point_id]
	var zone_id := str(point.get("zone_id", ""))
	var owner_id := str(point.get("owner_gang_id", ""))
	for gang in _atlas.get("gangs", []):
		if gang is Dictionary and str(gang.get("zone_id", "")) == zone_id and str(gang.get("id", "")) != owner_id:
			return str(gang.get("id", ""))
	return ""

func get_control_point_count() -> int:
	return markers.size()

func get_control_point_owner(point_id: String) -> String:
	return str(points.get(point_id, {}).get("owner_gang_id", ""))

func get_capture_progress(point_id: String) -> float:
	return float(progress_by_point.get(point_id, 0.0))

func _owner_name(gang_id: String) -> String:
	for gang in _atlas.get("gangs", []):
		if gang is Dictionary and str(gang.get("id", "")) == gang_id:
			return str(gang.get("name", gang_id))
	return gang_id

func _faction_name(zone_id: String) -> String:
	for faction in _atlas.get("factions", []):
		if faction is Dictionary and str(faction.get("dominant_zone_id", "")) == zone_id:
			return str(faction.get("name", "Facção"))
	return "Facção"

func _gang_color(gang_id: String) -> Color:
	var colors := {
		"gang_a1": Color(0.22, 0.58, 0.82), "gang_a2": Color(0.1, 0.82, 0.96),
		"gang_b1": Color(0.82, 0.36, 0.18), "gang_b2": Color(0.98, 0.66, 0.28),
		"gang_c1": Color(0.52, 0.32, 0.84), "gang_c2": Color(0.78, 0.58, 0.98),
		"gang_d1": Color(0.16, 0.62, 0.48), "gang_d2": Color(0.36, 0.86, 0.68)
	}
	return colors.get(gang_id, Color(0.72, 0.82, 0.9))

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = 0.12
	material.roughness = 0.5
	material.emission_enabled = true
	material.emission = color * 0.18
	return material
