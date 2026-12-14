class_name LabTvLvl0005TwoSByteToShort
extends Node


signal on_value_x_y_as_sbyte_127_changed(x: int, y: int)
signal on_value_x_y_as_byte_255_changed(x: int, y: int)

@export var _x_first_byte: int
@export var _x_second_byte: int
@export var _x_first_sbyte: int
@export var _x_second_sbyte: int


func push_in_x_y_bytes(first_byte_value: int, second_byte_value: int) -> void:
	if _x_first_byte != first_byte_value or _x_second_byte != second_byte_value:
		_x_first_byte = first_byte_value
		_x_second_byte = second_byte_value
		_x_first_sbyte = _x_first_byte - 128
		_x_second_sbyte = _x_second_byte - 128
		on_value_x_y_as_sbyte_127_changed.emit(_x_first_sbyte, _x_second_sbyte)
		on_value_x_y_as_byte_255_changed.emit(_x_first_byte, _x_second_byte)
