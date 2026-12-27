class_name LabTvLvl0005PackedByteArraySplitter
extends Node

signal on_received_byte_0(analog_value_0_255: int)
signal on_received_byte_1(analog_value_0_255: int)
signal on_received_byte_as_pair(analog_value_0_255_0: int, analog_value_0_255_1: int)


func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	if packed_bytes.size() == 1:
		on_received_byte_0.emit(packed_bytes[0])

	if packed_bytes.size() == 2:
		on_received_byte_as_pair.emit(packed_bytes[0], packed_bytes[1])
		on_received_byte_0.emit(packed_bytes[0])
		on_received_byte_1.emit(packed_bytes[1])
