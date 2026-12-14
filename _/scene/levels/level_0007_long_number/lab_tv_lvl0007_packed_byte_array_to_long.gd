class_name LabTvLvl0007PackedByteArrayToLong
extends Node


signal on_long_little_endian_updated(long_value: int)
signal on_long_little_endian_updated_as_string(text_: String)

func push_in_packed_byte_array(packed_array: PackedByteArray) -> void:
	if packed_array.size() == 8:
		var long_value: int = packed_array.decode_s64(0)
		on_long_little_endian_updated.emit(long_value)
		on_long_little_endian_updated_as_string.emit(str(long_value))


func _on_lab_tv_lvl_0007_ulong_to_distance_and_seconds_light_year_on_distance_as_light_years(distance: String) -> void:
	pass # Replace with function body.
