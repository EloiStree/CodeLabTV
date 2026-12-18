class_name LabTVLevel0009ByteAsTwoFloats
extends Node

signal on_left_right_motor_value_received(left_motor_value: float, right_motor_value: float)



func push_in_packed_byte_array(packed_byte_array: PackedByteArray) -> void:
	var left_motor_value: float = packed_byte_array.decode_float(0)
	var right_motor_value: float = packed_byte_array.decode_float(4)
	on_left_right_motor_value_received.emit(left_motor_value, right_motor_value)
