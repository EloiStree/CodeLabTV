class_name LabTVLevel0016RotateAroundVertical
extends Node



@export var _rotation_anchor: Node3D
@export var _rotation_speed_in_degree: float = 10
@export var _is_rotating: bool = true



func _process(delta: float) -> void:
	if _is_rotating and _rotation_anchor:
		_rotation_anchor.rotate_y(deg_to_rad(_rotation_speed_in_degree) * delta)
