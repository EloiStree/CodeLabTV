class_name LabTVLevel0008EightByteSplitAsFourBytes
extends Node


signal on_first_float_four_bytes(data: PackedByteArray)
signal on_second_float_four_bytes(data: PackedByteArray)

func push_in_packed_byte_array(data: PackedByteArray) -> void:
	if data.size() == 8:
		var first_four_bytes: PackedByteArray = data.slice(0, 4)
		var second_four_bytes: PackedByteArray = data.slice(4, 8)
		on_first_float_four_bytes.emit(first_four_bytes)
		on_second_float_four_bytes.emit(second_four_bytes)
	if data.size() == 4:
		var first_four_bytes: PackedByteArray = data.slice(0, 4)
		on_first_float_four_bytes.emit(first_four_bytes)
