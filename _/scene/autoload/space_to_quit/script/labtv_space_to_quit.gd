

class_name LabTvSpaceToQuit
extends Node


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_SPACE:
		get_tree().quit()
