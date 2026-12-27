class_name LabTvLvl0001ChangeBackgroundCameraBlackWhite
extends Node


@export var _camera:Camera3D
@export var _white_color:Color = Color(1, 1, 1)
@export var _black_color:Color = Color(0, 0, 0)


func change_background_with_black_white(is_white: bool) -> void:
	_camera.environment.background_mode = Environment.BG_COLOR
	if is_white:
		_camera.environment.background_color = _white_color
	else:
		_camera.environment.background_color = _black_color
