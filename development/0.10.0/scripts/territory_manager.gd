extends Node
## Runtime ownership service for the eight fictional control points.
## Call capture_control_point only after the gameplay encounter has been won.
## This service validates the territory rules and persists the resulting owner.

signal control_point_owner_changed(point_id: String, previous_owner: String, new_owner: String)

const ATLAS_PATH := "res://data/world/territorial_atlas.json"
const WORLD_OWNERSHIP_KEY := "control_point_ownership"

var _points_by_id: Dictionary = {}
var _gangs_by_id: Dictionary = {}
var _atlas_loaded := false

func _ready() -> void:
	reload_from_save()

func reload_from_save() -> bool:
	_atlas_loaded = _load_atlas()
	if not _atlas_loaded:
		return false
	var save_manager := get_node_or_null("/root/SaveManager")
	if save_manager == null:
		push_error("TerritoryManager: SaveManager não está disponível.")
		return false
	if save_manager.state.is_empty():
		save_manager.new_game()
	var world: Dictionary = save_manager.state.get("world", {})
	var stored: Dictionary = world.get(WORLD_OWNERSHIP_KEY, {})
	var normalized: Dictionary = {}
	for point_id in _points_by_id:
		var point: Dictionary = _points_by_id[point_id]
		var default_owner := str(point.get("owner_gang_id", ""))
		var saved_owner := str(stored.get(point_id, default_owner))
		if _gang_is_valid_for_zone(saved_owner, str(point.get("zone_id", ""))):
			normalized[point_id] = saved_owner
		else:
			push_warning("TerritoryManager: domínio salvo inválido; restaurando proprietário inicial de " + point_id)
			normalized[point_id] = default_owner
	world[WORLD_OWNERSHIP_KEY] = normalized
	save_manager.state["world"] = world
	return true

func _load_atlas() -> bool:
	_points_by_id.clear()
	_gangs_by_id.clear()
	var file := FileAccess.open(ATLAS_PATH, FileAccess.READ)
	if file == null:
		push_error("TerritoryManager: atlas territorial não encontrado.")
		return false
	var parsed = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		push_error("TerritoryManager: JSON do atlas inválido.")
		return false
	var model: Dictionary = parsed.get("world_model", {})
	for gang_value in model.get("gangs", []):
		var gang: Dictionary = gang_value
		var gang_id := str(gang.get("id", ""))
		if gang_id.is_empty() or _gangs_by_id.has(gang_id):
			push_error("TerritoryManager: gangue com ID vazio ou duplicado.")
			return false
		_gangs_by_id[gang_id] = gang.duplicate(true)
	for point_value in model.get("control_points", []):
		var point: Dictionary = point_value
		var point_id := str(point.get("id", ""))
		var zone_id := str(point.get("zone_id", ""))
		var owner_id := str(point.get("owner_gang_id", ""))
		var between: Array = point.get("between_neighborhood_ids", [])
		if point_id.is_empty() or _points_by_id.has(point_id):
			push_error("TerritoryManager: ponto de controle com ID vazio ou duplicado.")
			return false
		if between.size() != 2 or str(between[0]) == str(between[1]) or not _gang_is_valid_for_zone(owner_id, zone_id):
			push_error("TerritoryManager: definição inválida para o ponto " + point_id)
			return false
		_points_by_id[point_id] = point.duplicate(true)
	if _points_by_id.size() != 8:
		push_error("TerritoryManager: o atlas deve declarar exatamente oito pontos de controle.")
		return false
	return true

func _gang_is_valid_for_zone(gang_id: String, zone_id: String) -> bool:
	if not _gangs_by_id.has(gang_id):
		return false
	return str(_gangs_by_id[gang_id].get("zone_id", "")) == zone_id

func get_control_point(point_id: String) -> Dictionary:
	if not _atlas_loaded or not _points_by_id.has(point_id):
		return {}
	var point: Dictionary = _points_by_id[point_id].duplicate(true)
	var save_manager := get_node_or_null("/root/SaveManager")
	if save_manager == null:
		return {}
	var world: Dictionary = save_manager.state.get("world", {})
	var owners: Dictionary = world.get(WORLD_OWNERSHIP_KEY, {})
	point["owner_gang_id"] = str(owners.get(point_id, point.get("owner_gang_id", "")))
	return point

func get_points_by_zone(zone_id: String) -> Array:
	var result: Array = []
	for point_id in _points_by_id:
		var point := get_control_point(str(point_id))
		if str(point.get("zone_id", "")) == zone_id:
			result.append(point)
	return result

func get_zone_control_summary(zone_id: String) -> Dictionary:
	var summary := {"zone_id": zone_id, "total": 0, "by_gang": {}}
	for point in get_points_by_zone(zone_id):
		var owner_id := str(point.get("owner_gang_id", ""))
		var counts: Dictionary = summary["by_gang"]
		counts[owner_id] = int(counts.get(owner_id, 0)) + 1
		summary["by_gang"] = counts
		summary["total"] = int(summary["total"]) + 1
	return summary

func capture_control_point(point_id: String, attacking_gang_id: String, expected_owner_gang_id: String) -> bool:
	if not _atlas_loaded or not _points_by_id.has(point_id):
		return false
	var point: Dictionary = _points_by_id[point_id]
	var zone_id := str(point.get("zone_id", ""))
	if not _gang_is_valid_for_zone(attacking_gang_id, zone_id):
		return false
	var save_manager := get_node_or_null("/root/SaveManager")
	if save_manager == null or save_manager.state.is_empty() or bool(save_manager.save_write_blocked):
		return false
	var world: Dictionary = save_manager.state.get("world", {})
	var owners: Dictionary = world.get(WORLD_OWNERSHIP_KEY, {})
	var current_owner := str(owners.get(point_id, point.get("owner_gang_id", "")))
	if current_owner != expected_owner_gang_id or current_owner == attacking_gang_id:
		return false
	var previous_state: Dictionary = save_manager.state.duplicate(true)
	owners[point_id] = attacking_gang_id
	world[WORLD_OWNERSHIP_KEY] = owners
	save_manager.state["world"] = world
	if not save_manager.save_game():
		save_manager.state = previous_state
		return false
	control_point_owner_changed.emit(point_id, current_owner, attacking_gang_id)
	return true
