class_name LabTVLevel0008RotateWheelsWithTwoFloat
extends Node



@export_range(-1.0, 1.0) var _percent_11_left_wheel: float
@export_range(-1.0, 1.0) var _percent_11_right_wheel: float

@export var _wheel_speed_angle_per_second: float =720

@export var _left_wheel_degrees: float
@export var _right_wheel_degrees: float

@export var _inverse_rotation_left_wheel: bool	
@export var _inverse_rotation_right_wheel: bool

@export var _left_wheel_anchor: Node3D
@export var _right_wheel_anchor: Node3D


		
func set_left_wheel(value: float) -> void:
	if value < -1.0:
		value = -1.0
	elif value > 1.0:
		value = 1.0
	_percent_11_left_wheel = value

func set_right_wheel(value: float) -> void:
	if value < -1.0:
		value = -1.0
	elif value > 1.0:
		value = 1.0
	_percent_11_right_wheel = value

func set_left_right_wheels(left_value: float, right_value: float) -> void:
	set_left_wheel(left_value)
	set_right_wheel(right_value)

func _process(delta: float) -> void:
	_left_wheel_degrees -= _percent_11_left_wheel * _wheel_speed_angle_per_second * delta
	_right_wheel_degrees -= _percent_11_right_wheel * _wheel_speed_angle_per_second * delta

	if abs(_left_wheel_degrees) > 360.0:
		_left_wheel_degrees = fmod(_left_wheel_degrees, 360.0)
	if abs(_right_wheel_degrees) > 360.0:
		_right_wheel_degrees = fmod(_right_wheel_degrees, 360.0)
		

	_left_wheel_anchor.rotation_degrees.x = -_left_wheel_degrees if _inverse_rotation_left_wheel else _left_wheel_degrees
	_right_wheel_anchor.rotation_degrees.x = -_right_wheel_degrees if _inverse_rotation_right_wheel else _right_wheel_degrees
