## This class allows a communication between the server developer and the client.
## It is an asbract layer in out with text and bytes using signal.
class_name LabTvTbioSenderPlayerToGameInstance
extends Node


@export var _instance_in_scene: LabTvTbioOutsidePlayerToGameInstance


func _ready():
	if not _instance_in_scene:
		push_warning("No instance of LabTvTbioOutsidePlayerToGameInstance assigned in the scene.")
	_instance_in_scene = LabTvTbioOutsidePlayerToGameInstance._instance_in_scene

func send_byte_to_game_from_player(byte_array : PackedByteArray):
	if _instance_in_scene:
		_instance_in_scene.send_byte_to_game_from_the_player(byte_array)

func send_text_to_game_from_player(text : String):
	if _instance_in_scene:
		_instance_in_scene.send_text_to_game_from_the_player(text)
