

## Listen from the singleton bridge betweem network and the game for request of the game to the player.
class_name LabTvTbioListenerGameInstanceToPlayer


extends Node

signal on_byte_request_game_to_player(byte_array : PackedByteArray)
signal on_text_request_game_to_player(text : String)

@export var _instance_found_in_scene:LabTvTbioOutsidePlayerToGameInstance


func _ready() -> void:
	_instance_found_in_scene = LabTvTbioOutsidePlayerToGameInstance._instance_in_scene
	if _instance_found_in_scene == null:
		push_warning("No instance of LabTvTbioOutsidePlayerToGameInstance found in the scene.")
		return
	_instance_found_in_scene.on_byte_request_game_to_player.connect(_on_byte_request_game_to_player)
	_instance_found_in_scene.on_text_request_game_to_player.connect(_on_text_request_game_to_player)

func _on_byte_request_game_to_player(byte_array : PackedByteArray) -> void:
	on_byte_request_game_to_player.emit(byte_array)

func _on_text_request_game_to_player(text : String) -> void:
	on_text_request_game_to_player.emit(text)
