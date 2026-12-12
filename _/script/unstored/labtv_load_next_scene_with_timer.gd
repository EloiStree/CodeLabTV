
## the lab TV game is supposed to be played by udp or websockets.
## Any input is consider a reload to the start menu that is the level 0

class_name LabTvLoadNextSceneWithTimer
extends Node

@export_file("*.tscn") var _scene_to_load: String
@export var _time_to_load_next_scene_in_build: float =5.0
@export var _time_to_load_next_scene_in_editor: float =0.5

func _ready() -> void:
	var time_to_wait: float = _time_to_load_next_scene_in_build 
	if is_running_in_editor():
		time_to_wait = _time_to_load_next_scene_in_editor
	else:
		time_to_wait = _time_to_load_next_scene_in_build
	await get_tree().create_timer(time_to_wait).timeout
	reload_main_scene()

func reload_main_scene() -> void:
	if _scene_to_load:
		get_tree().change_scene_to_file(_scene_to_load)


func is_running_in_editor() -> bool:
	return OS.has_feature("editor")
