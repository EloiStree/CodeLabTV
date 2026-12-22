class_name LabTVLevel0032EulerYXZ
extends Node


signal on_rotation_steps_updated(step_x: int, step_y: int, step_z: int)
signal on_rotation_degrees_updated(degrees_x: float, degrees_y: float, degrees_z: float)


@export var _rotation_node_y:Node3D
@export var _rotation_node_x:Node3D
@export var _rotation_node_z:Node3D



@export var _degrees_per_step: float=0.176

@export var _step_x: int
@export var _step_y: int
@export var _step_z: int
@export var _inverse_x: bool = false
@export var _inverse_y: bool = false
@export var _inverse_z: bool = false

@export var _use_process_for_debugging: bool = false

var _step_per_revolution: int = 360.0/0.176


func _ready() -> void:
	refresh_rotation_of_nodes()
	_step_per_revolution = 360.0/_degrees_per_step


func refresh_rotation_of_nodes() -> void:
	_rotation_node_y.rotation_degrees.y = (-1 if _inverse_y else 1) * _step_y * _degrees_per_step
	_rotation_node_x.rotation_degrees.x = (-1 if _inverse_x else 1) * _step_x * _degrees_per_step
	_rotation_node_z.rotation_degrees.z = (-1 if _inverse_z else 1) * _step_z * _degrees_per_step
	on_rotation_steps_updated.emit(_step_x, _step_y, _step_z)
	on_rotation_degrees_updated.emit(_rotation_node_x.rotation_degrees.x, _rotation_node_y.rotation_degrees.y, _rotation_node_z.rotation_degrees.z)

func _process(delta: float) -> void:
	if _use_process_for_debugging:
		refresh_rotation_of_nodes()

func set_from_three_signed_short_as_steps(pack:PackedByteArray) -> void:
	var local_step_x:int=0
	var local_step_y:int=0
	var local_step_z:int=0
	if pack.size() >= 4:
		local_step_x = pack.decode_s32(0)
	if pack.size() >= 8:
		local_step_y = pack.decode_s32(4)
	if pack.size() >= 12:
		local_step_z = pack.decode_s32(8)

	_step_x += local_step_x
	_step_y += local_step_y
	_step_z += local_step_z
	refresh_rotation_of_nodes()


func set_from_three_signed_byte_as_steps(pack:PackedByteArray) -> void:
	var local_step_x:int=0
	var local_step_y:int=0
	var local_step_z:int=0
	if pack.size() >= 1:
		local_step_x = pack.decode_s8(0)
	if pack.size() >= 2:
		local_step_y = pack.decode_s8(1)
	if pack.size() >= 3:
		local_step_z = pack.decode_s8(2)

	_step_x += local_step_x
	_step_y += local_step_y
	_step_z += local_step_z
	refresh_rotation_of_nodes()


func set_from_3_float_with_packed_bytes_as_percent(pack:PackedByteArray) -> void:

	var local_percent_x:float=0.0
	var local_percent_y:float=0.0
	var local_percent_z:float=0.0
	if pack.size() >= 4:
		local_percent_x = pack.decode_float(0)
	if pack.size() >= 8:
		local_percent_y = pack.decode_float(4)
	if pack.size() >= 12:
		local_percent_z = pack.decode_float(8)

	var step_from_percent:float = 100.0
	_step_x = int(local_percent_x * step_from_percent)
	_step_y = int(local_percent_y * step_from_percent)
	_step_z = int(local_percent_z * step_from_percent)
	refresh_rotation_of_nodes()
