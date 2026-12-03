
## the lab TV game is supposed to be played by udp or websockets.
## Any input is consider a reload to the start menu that is the level 0

class_name LabTvEscapeToMainMenu
extends Node

@export var main_menu_scene: PackedScene

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		reload_main_scene(	)
	elif event is InputEventJoypadButton and event.pressed:
		reload_main_scene()

func reload_main_scene() -> void:
	if main_menu_scene:
		get_tree().change_scene_to_packed(main_menu_scene)
