class_name LabTVLevel0013FaceCamera

extends Node

@export var _quad_mesh_instance_target: MeshInstance3D
@export var _camera_target: Camera3D


func _process(delta: float) -> void:
	if _quad_mesh_instance_target and _camera_target:
		_quad_mesh_instance_target.look_at(_camera_target.global_transform.origin, Vector3.UP)
