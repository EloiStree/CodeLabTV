class_name LabTVLvl0013ColorPointWithPosition
extends Node


signal on_position_xyz_unity_updated(x: float, y: float, z: float)
signal on_color_rgba_updated(red: float, green: float, blue: float, alpha: float)
signal on_color_updated(color: Color)


@export var _node_to_move_as_local: Node3D
@export var _linked_mesh: MeshInstance3D


@export var _red:float =0
@export var _green:float=0
@export var _blue:float=0
@export var _alpha:float=1

func _ready() -> void:
	refresh_color()


func set_with_packed_byte_array(data: PackedByteArray) -> void:
	if data.size() == 0:
		return

	_red = float(data[0]) / 255.0
	if data.size() >= 2:
		_green = float(data[1]) / 255.0
	if data.size() >= 3:
		_blue = float(data[2]) / 255.0
	if data.size() >= 4:
		_alpha = float(data[3]) / 255.0
	refresh_color()

func set_color_red(value: float) -> void:
	_red = clamp(value, 0.0, 1.0)
	refresh_color()

func set_color_green(value: float) -> void:
	_green = clamp(value, 0.0, 1.0)
	refresh_color()

func set_color_blue(value: float) -> void:
	_blue = clamp(value, 0.0, 1.0)
	refresh_color()

func set_color_alpha(value: float) -> void:
	_alpha = clamp(value, 0.0, 1.0)
	refresh_color()


func set_color_rgba(red: float, green: float, blue: float, alpha: float) -> void:
	_red = clamp(red, 0.0, 1.0)
	_green = clamp(green, 0.0, 1.0)
	_blue = clamp(blue, 0.0, 1.0)
	_alpha = clamp(alpha, 0.0, 1.0)
	refresh_color()


func _set_position_as_local_as_xyz_unity(x: float, y: float, z: float) -> void:
	if _node_to_move_as_local:
		_node_to_move_as_local.position = Vector3(x, y, -z)
		emit_signal("on_position_xyz_unity_updated", x, y, z)


func refresh_color() -> void:
	_red = clamp(_red, 0.0, 1.0)
	_green = clamp(_green, 0.0, 1.0)
	_blue = clamp(_blue, 0.0, 1.0)
	_alpha = clamp(_alpha, 0.0, 1.0)

	_set_albedo_mesh_color(Color(_red, _green, _blue, _alpha))
	_set_position_as_local_as_xyz_unity(_red, _green, _blue)
	emit_signal("on_color_rgba_updated", _red, _green, _blue, _alpha)
	emit_signal("on_color_updated", Color(_red, _green, _blue, _alpha))


func _set_albedo_mesh_color(color: Color) -> void:
	if _linked_mesh:
		var material := _linked_mesh.get_active_material(0)
		if material and material is StandardMaterial3D:
			material.albedo_color = color
			_linked_mesh.set_surface_override_material(0, material)
