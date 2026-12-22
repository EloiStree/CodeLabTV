class_name LabTvCheatCodeNextLevel
extends Node

@export var _player_input: LabTvTbioListenerPlayerToGameInstance
@export var _next_level_loader: LabTvLoadPreviousNextFollowingLevel

@export var _package_size_next: int = 12345
@export var _package_size_previous: int = 12344


func _ready() -> void:
	get_tree().scene_changed.connect(_on_scene_changed)
	_refresh_scene_references()


func _on_scene_changed() -> void:
	_refresh_scene_references()


func _refresh_scene_references() -> void:
	if is_instance_valid(_player_input) and _player_input.on_byte_request_player_to_game_instance.is_connected(_on_cheat_code_entered):
		_player_input.on_byte_request_player_to_game_instance.disconnect(_on_cheat_code_entered)

	_player_input = null
	_next_level_loader = null
	look_in_scene_for_player_input()
	look_in_scene_for_next_level_loader()

	if _player_input != null and _next_level_loader != null:
		_player_input.on_byte_request_player_to_game_instance.connect(_on_cheat_code_entered)



func _on_cheat_code_entered(pack:PackedByteArray) -> void:
	if pack.size() == _package_size_next:
		_next_level_loader.load_next_level_with_inspector_delay()
	
	elif pack.size() == _package_size_previous:
		_next_level_loader.load_previous_level_with_inspector_delay()


func look_in_scene_for_player_input() -> void:
	_player_input = find_node_with_script(LabTvTbioListenerPlayerToGameInstance)


func look_in_scene_for_next_level_loader() -> void:
	_next_level_loader = find_node_with_script(LabTvLoadPreviousNextFollowingLevel)


func get_all_nodes_in_scene_recursive() -> Array[Node]:
	var nodes: Array[Node] = []
	_add_nodes_recursive(get_tree().get_root(), nodes)
	return nodes

func find_node_with_script(script: Script) -> Node:
	if script == null:
		return null
	for node in get_all_nodes_in_scene_recursive():
		if node.get_script() == script:
			return node
	return null

func _add_nodes_recursive(node: Node, nodes: Array[Node]) -> void:
	nodes.append(node)
	for child in node.get_children():
		_add_nodes_recursive(child, nodes)
