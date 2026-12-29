## This class allows a communication between the server developer and the client.
## It is an asbract layer in out with text and bytes using signal.
class_name LabTvTbioOutsidePlayerToGameInstance
extends Node

static var _instance_in_scene: LabTvTbioOutsidePlayerToGameInstance
	

func _init() -> void:
	if _instance_in_scene:
		push_warning("An instance of LabTvOutsidePlayerToGameInstance already exists in the scene.")
	_instance_in_scene = self




signal on_byte_request_player_to_game( byte_array : PackedByteArray)

signal on_text_request_player_to_game( text : String)
	
signal on_byte_request_game_to_player( byte_array : PackedByteArray)

signal on_text_request_game_to_player( text : String)


@export var _last_byte_player_to_game : PackedByteArray
@export var _last_text_player_to_game : String
@export var _last_byte_game_to_player : PackedByteArray
@export var _last_text_game_to_player : String


static func get_instance_in_scene():
	return _instance_in_scene

func send_byte_to_player_from_the_game(byte_array : PackedByteArray):
	_last_byte_game_to_player = byte_array
	on_byte_request_game_to_player.emit(byte_array)

func send_text_to_player_from_the_game(text : String):
	_last_text_game_to_player = text
	on_text_request_game_to_player.emit(text)


func send_byte_to_game_from_the_player(byte_array : PackedByteArray):
	_last_byte_player_to_game = byte_array
	on_byte_request_player_to_game.emit(byte_array)

func send_text_to_game_from_the_player(text : String):
	_last_text_player_to_game = text
	on_text_request_player_to_game.emit(text)


func static_send_byte_to_player_from_the_game(byte_array : PackedByteArray):
	if _instance_in_scene:
		_instance_in_scene.send_byte_to_player_from_the_game(byte_array)

func static_send_text_to_player_from_the_game(text : String):
	if _instance_in_scene:
		_instance_in_scene.send_text_to_player_from_the_game(text)

func static_send_byte_to_game_from_the_player(byte_array : PackedByteArray):
	if _instance_in_scene:
		_instance_in_scene.send_byte_to_game_from_the_player(byte_array)

func static_send_text_to_game_from_the_player(text : String):
	if _instance_in_scene:
		_instance_in_scene.send_text_to_game_from_the_player(text)
