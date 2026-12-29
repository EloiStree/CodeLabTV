
## Listen from the singleton bridge betweem network and the game for request of the player to the game.
class_name LabTvTbioListenerPlayerToGameInstance

extends Node

signal on_byte_request_player_to_game_instance(byte_array : PackedByteArray)
signal on_text_request_player_to_game_instance(text : String)


@export var _instance_found_in_scene:LabTvTbioOutsidePlayerToGameInstance

func _ready() -> void:
	_instance_found_in_scene = get_instance_in_scene()
	if _instance_found_in_scene == null:
		push_warning("No instance of LabTvTbioOutsidePlayerToGameInstance found in the scene.")
		return
		
	_instance_found_in_scene.on_byte_request_player_to_game.connect(_on_byte_request_player_to_game_instance)
	_instance_found_in_scene.on_text_request_player_to_game.connect(_on_text_request_player_to_game_instance)

func _on_byte_request_player_to_game_instance(byte_array : PackedByteArray) -> void:
		on_byte_request_player_to_game_instance.emit(byte_array)

func _on_text_request_player_to_game_instance(text : String) -> void:
	on_text_request_player_to_game_instance.emit(text)


func get_instance_in_scene() -> LabTvTbioOutsidePlayerToGameInstance:
	return LabTvTbioOutsidePlayerToGameInstance.get_instance_in_scene()
