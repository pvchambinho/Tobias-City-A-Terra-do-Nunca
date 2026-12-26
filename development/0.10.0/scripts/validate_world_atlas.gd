extends SceneTree
## Valida a estrutura de gameplay sem confundir os bairros ficcionais com referências cartográficas reais.

const ATLAS_PATH := "res://data/world/territorial_atlas.json"
const ZONE_IDS := ["zone_a", "zone_b", "zone_c", "zone_d"]
const ZONE_NAMES := ["Norte", "Leste", "Sul", "Oeste"]
const FACTION_IDS := ["faction_a", "faction_b", "faction_c", "faction_d"]
const FACTION_NAMES := ["Consórcio Vértice", "Liga da Ferrugem", "Coletivo Nébula", "Clã da Maré"]
const GANG_IDS := ["gang_a1", "gang_a2", "gang_b1", "gang_b2", "gang_c1", "gang_c2", "gang_d1", "gang_d2"]
const GANG_NAMES := ["Cães de Vidro", "Linha de Choque", "Forja Baixa", "Martelo Cinza", "Sinal Fantasma", "Máscaras de Dados", "Cais Seco", "Dentes do Rio"]
const REAL_NEIGHBORHOOD_IDS := [
	"palame", "santa_rita", "pinheiro", "avenida", "bom_jardim",
	"vicentino", "bela_vista", "cruz", "campos", "castelo_branco",
	"santos_dumont", "suti", "centenario", "zona_de_expansao", "sao_jose"
]
const REAL_NEIGHBORHOOD_NAMES := [
	"Palame", "Santa Rita", "Pinheiro", "Avenida", "Bom Jardim",
	"Vicentino", "Bela Vista", "Cruz", "Campos", "Castelo Branco",
	"Santos Dumont", "Suti", "Centenário", "Zona de Expansão", "São José"
]
const REAL_ORIENTATIONS := [
	"southwest", "west", "west_southwest", "west", "north_northwest",
	"central", "north_central", "northwest", "south", "south_central",
	"southeast_central", "southeast", "east", "northeast", "southeast_south"
]

func _initialize() -> void:
	var file := FileAccess.open(ATLAS_PATH, FileAccess.READ)
	if file == null:
		_fail("Não foi possível abrir o atlas.")
		return
	var parsed = JSON.parse_string(file.get_as_text())
	file.close()
	if typeof(parsed) != TYPE_DICTIONARY:
		_fail("O atlas não contém JSON válido.")
		return
	if str(parsed.get("schema_version", "")) != "1.0" or str(parsed.get("project", "")) != "Tobias City — A Terra do Nunca":
		_fail("Versão ou identidade do projeto divergente.")

	var world: Dictionary = parsed.get("world_model", {})
	var zones: Array = world.get("zones", [])
	var factions: Array = world.get("factions", [])
	var gangs: Array = world.get("gangs", [])
	var real_neighborhoods: Array = world.get("neighborhoods", [])
	var gameplay_neighborhoods: Array = world.get("gameplay_neighborhoods", [])
	var control_points: Array = world.get("control_points", [])
	if zones.size() != 4 or factions.size() != 4 or gangs.size() != 8:
		_fail("A estrutura exige quatro zonas, quatro facções e oito gangues.")
		return
	if real_neighborhoods.size() != 15 or gameplay_neighborhoods.size() != 16:
		_fail("Separar 15 referências cartográficas atuais dos 16 bairros de gameplay.")
		return

	var core: Dictionary = world.get("central_core", {})
	if core.get("id", "") != "centro" or core.get("name", "") != "Centro":
		_fail("O Centro deve permanecer como núcleo urbano distinto dos 16 bairros de gameplay.")
		return

	var zone_by_id: Dictionary = {}
	for i in range(4):
		var zone: Dictionary = zones[i]
		var zone_id := str(zone.get("id", ""))
		if zone_id != ZONE_IDS[i] or str(zone.get("name", "")) != ZONE_NAMES[i]:
			_fail("Identidade ou ordem das quatro zonas divergente: " + zone_id)
			return
		if str(zone.get("faction_id", "")) != FACTION_IDS[i]:
			_fail("Facção associada incorretamente à zona: " + zone_id)
			return
		var members: Array = zone.get("neighborhood_ids", [])
		if members.size() != 4:
			_fail("Cada zona deve organizar exatamente quatro bairros de gameplay: " + zone_id)
			return
		zone_by_id[zone_id] = zone

	var gameplay_ids: Dictionary = {}
	var gameplay_counts: Dictionary = {}
	for item in gameplay_neighborhoods:
		var neighborhood: Dictionary = item
		var neighborhood_id := str(neighborhood.get("id", ""))
		var zone_id := str(neighborhood.get("zone_id", ""))
		if neighborhood_id.is_empty() or gameplay_ids.has(neighborhood_id):
			_fail("ID de bairro de gameplay vazio ou duplicado: " + neighborhood_id)
			return
		if not zone_by_id.has(zone_id):
			_fail("Bairro de gameplay vinculado a zona inexistente: " + neighborhood_id)
			return
		gameplay_ids[neighborhood_id] = true
		gameplay_counts[zone_id] = int(gameplay_counts.get(zone_id, 0)) + 1
		if str(neighborhood.get("status", "")) != "gameplay_slot_defined_cartographic_identity_pending":
			_fail("Status do bairro de gameplay inesperado: " + neighborhood_id)
			return
	for zone_id in ZONE_IDS:
		if int(gameplay_counts.get(zone_id, 0)) != 4:
			_fail("Cada zona deve conter quatro bairros de gameplay: " + zone_id)
			return
		var zone_members: Array = zone_by_id[zone_id].get("neighborhood_ids", [])
		for member_id in zone_members:
			if not gameplay_ids.has(str(member_id)):
				_fail("Zona referencia bairro de gameplay inexistente: " + str(member_id))
				return
	for neighborhood_id in gameplay_ids.keys():
		if not zone_by_id.values().any(func(z): return z.get("neighborhood_ids", []).has(neighborhood_id)):
			_fail("Bairro de gameplay não consta na lista de sua zona: " + str(neighborhood_id))
			return

	var real_ids: Dictionary = {}
	for i in range(real_neighborhoods.size()):
		var neighborhood: Dictionary = real_neighborhoods[i]
		var neighborhood_id := str(neighborhood.get("id", ""))
		if neighborhood_id != REAL_NEIGHBORHOOD_IDS[i] or str(neighborhood.get("name", "")) != REAL_NEIGHBORHOOD_NAMES[i]:
			_fail("Referência cartográfica real divergente: " + neighborhood_id)
			return
		if neighborhood.get("zone_id", null) != null or str(neighborhood.get("mapping_status", "")) != "pending_verified_cartography":
			_fail("Não atribuir referência real a zona sem validação cartográfica: " + neighborhood_id)
			return
		if str(neighborhood.get("reference_orientation", "")) != REAL_ORIENTATIONS[i]:
			_fail("Orientação cartográfica aproximada divergente: " + neighborhood_id)
			return
		if str(neighborhood.get("orientation_evidence", "")) != "ufs_figure_06_2022" or str(neighborhood.get("orientation_precision", "")) != "approximate_visual_reference_not_geometry":
			_fail("Evidência cartográfica não pode ser tratada como geometria: " + neighborhood_id)
			return
		if real_ids.has(neighborhood_id):
			_fail("Referência cartográfica duplicada: " + neighborhood_id)
			return
		real_ids[neighborhood_id] = true

	var faction_ids: Dictionary = {}
	for i in range(4):
		var faction: Dictionary = factions[i]
		var faction_id := str(faction.get("id", ""))
		if faction_id != FACTION_IDS[i] or str(faction.get("name", "")) != FACTION_NAMES[i]:
			_fail("Identidade de facção divergente: " + faction_id)
			return
		if faction.get("dominant_zone_id", "") != ZONE_IDS[i]:
			_fail("Zona dominante da facção divergente: " + faction_id)
			return
		var pair: Array = faction.get("gang_ids", [])
		if pair != [GANG_IDS[i * 2], GANG_IDS[i * 2 + 1]]:
			_fail("Cada facção deve conter seu par de gangues: " + faction_id)
			return
		faction_ids[faction_id] = true

	var gang_ids_seen: Dictionary = {}
	var gangs_per_zone: Dictionary = {}
	for i in range(8):
		var gang: Dictionary = gangs[i]
		var gang_id := str(gang.get("id", ""))
		var zone_id := str(gang.get("zone_id", ""))
		var faction_id := str(gang.get("faction_id", ""))
		if gang_id != GANG_IDS[i] or str(gang.get("name", "")) != GANG_NAMES[i]:
			_fail("Identidade de gangue divergente: " + gang_id)
			return
		if gang_ids_seen.has(gang_id) or not zone_by_id.has(zone_id) or not faction_ids.has(faction_id):
			_fail("Gangue duplicada ou com vínculo inválido: " + gang_id)
			return
		if zone_by_id[zone_id].get("faction_id", "") != faction_id:
			_fail("Gangue vinculada à facção errada: " + gang_id)
			return
		gang_ids_seen[gang_id] = true
		gangs_per_zone[zone_id] = int(gangs_per_zone.get(zone_id, 0)) + 1
	for zone_id in ZONE_IDS:
		if int(gangs_per_zone.get(zone_id, 0)) != 2:
			_fail("Cada zona deve ter duas gangues: " + zone_id)
			return

	var control_ids: Dictionary = {}
	for item in control_points:
		var point: Dictionary = item
		var point_id := str(point.get("id", ""))
		var owner_id := str(point.get("owner_gang_id", ""))
		var zone_id := str(point.get("zone_id", ""))
		var between: Array = point.get("between_neighborhood_ids", [])
		if point_id.is_empty() or control_ids.has(point_id):
			_fail("Ponto de controle com ID vazio ou duplicado: " + point_id)
			return
		if not gang_ids_seen.has(owner_id) or not zone_by_id.has(zone_id) or between.size() != 2 or str(between[0]) == str(between[1]):
			_fail("Ponto de controle com proprietário, zona ou ligação inválida: " + point_id)
			return
		if not gameplay_ids.has(str(between[0])) or not gameplay_ids.has(str(between[1])):
			_fail("Ponto de controle deve conectar dois bairros de gameplay: " + point_id)
			return
		var zone_members: Array = zone_by_id[zone_id].get("neighborhood_ids", [])
		if not zone_members.has(str(between[0])) or not zone_members.has(str(between[1])):
			_fail("Ponto de controle deve conectar dois bairros da própria zona: " + point_id)
			return
		if str(gangs[ GANG_IDS.find(owner_id) ].get("zone_id", "")) != zone_id:
			_fail("Ponto de controle atribuído à zona errada: " + point_id)
			return
		control_ids[point_id] = true
	if control_ids.size() > 8:
		_fail("A estrutura inicial deve conter exatamente oito pontos de controle.")
		return
	if control_ids.size() != 8:
		_fail("A estrutura inicial deve conter exatamente oito pontos de controle.")
		return
	for zone_id in ZONE_IDS:
		var zone_point_count := 0
		for point in control_points:
			if str(point.get("zone_id", "")) == zone_id:
				zone_point_count += 1
		if zone_point_count != 2:
			_fail("Cada zona deve conter exatamente dois pontos de controle: " + zone_id)
			return

	var mapping_policy: Dictionary = parsed.get("mapping_policy", {})
	if int(mapping_policy.get("gameplay_neighborhood_count", 0)) != 16 or mapping_policy.get("keep_real_cartography_separate_from_gameplay_slots", false) != true:
		_fail("A política deve separar os 16 bairros de gameplay da cartografia real.")
		return
	if mapping_policy.get("assign_neighborhoods_only_after", "") != "verified_contiguous_cartographic_review" or mapping_policy.get("do_not_invent_road_geometry", false) != true:
		_fail("A atribuição geográfica exige revisão cartográfica e proíbe inventar vias.")
		return
	var continuous_world: Dictionary = parsed.get("continuous_world", {})
	if continuous_world.get("enabled", false) != true or continuous_world.get("travel_mode", "") != "continuous_on_foot" or continuous_world.get("mandatory_district_teleport", true) != false:
		_fail("A exploração deve permanecer contínua e sem teleporte obrigatório.")
		return
	var home: Dictionary = parsed.get("player_home", {})
	if home.get("neighborhood_reference", "") != "Lagoa da Porta" or home.get("street_reference", "") != "Travessa Maria Alves de Menezes (Maria Mulata)" or home.get("street_reference_usage", "") != "cartographic_only" or home.get("exact_coordinates_status", "") != "not_verified":
		_fail("A referência residencial deve permanecer cartográfica e sem coordenadas não verificadas.")
		return

	print("ATLAS_OK: Centro + 16 bairros de gameplay + 4 zonas (4 por zona) + 8 gangues (2 por zona) + pontos de controle entre bairros; 15 referências cartográficas mantidas separadas.")
	quit(0)

func _fail(message: String) -> void:
	push_error("ATLAS_VALIDATION_FAILED: " + message)
	quit(1)
