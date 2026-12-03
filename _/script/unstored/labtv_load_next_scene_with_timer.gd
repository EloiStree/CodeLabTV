
## the lab TV game is supposed to be played by udp or websockets.
## Any input is consider a reload to the start menu that is the level 0

class_name LabTvLoadNextSceneWithTimer
extends Node

@export var _scene_to_load: PackedScene
@export var _time_to_load_next_scene: float =5.0

func _ready() -> void:
	await get_tree().create_timer(_time_to_load_next_scene).timeout
	reload_main_scene()

func reload_main_scene() -> void:
	if _scene_to_load:
		get_tree().change_scene_to_packed(_scene_to_load)
