class_name LabTVLevel0022RedirectBytes
extends Node

signal on_zero_bytes_found()
signal on_one_bytes_found()
signal on_integer_degree_per_seconds_found(degree_per_seconds: int)
signal on_leds_destination_packed_found(pack: PackedByteArray)

func push_in_packed_byte_array(pack: PackedByteArray) -> void:
	var size := pack.size()
	if size == 0:
		emit_signal("on_zero_bytes_found")
	elif size == 1:
		emit_signal("on_one_bytes_found")
	elif size==4:
		on_integer_degree_per_seconds_found.emit(pack.decode_s32(0))
	else:
		on_leds_destination_packed_found.emit(pack)
