## Send requests from the game to the player through the singleton bridge.
class_name LabTvTbioSenderGameToPlayerGate
extends Node


@export var _instance_in_scene: LabTvTbioOutsidePlayerToGameInstance


func _ready():
	if not _instance_in_scene:
		push_warning("No instance of LabTvTbioOutsidePlayerToGameInstance assigned in the scene.")
	_instance_in_scene = LabTvTbioOutsidePlayerToGameInstance._instance_in_scene

func send_byte_to_player_from_the_game(byte_array : PackedByteArray):
	if _instance_in_scene:
		_instance_in_scene.send_byte_to_player_from_the_game(byte_array)

func send_text_to_player_from_the_game(text : String):
	if _instance_in_scene:
		_instance_in_scene.send_text_to_player_from_the_game(text)