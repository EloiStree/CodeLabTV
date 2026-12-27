class_name LabTvLvl0004PackedByteArraySplitter
extends Node

signal on_received_byte_0(analog_value_0_255: int)
signal on_received_byte_1(analog_value_0_255: int)
signal on_received_byte_2(analog_value_0_255: int)
signal on_received_byte_3(analog_value_0_255: int)
signal on_received_byte_4(analog_value_0_255: int)
signal on_received_byte_5(analog_value_0_255: int)
signal on_received_byte_6(analog_value_0_255: int)
signal on_received_byte_7(analog_value_0_255: int)

func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	if packed_bytes.size() > 0:
		on_received_byte_0.emit(packed_bytes[0])
	if packed_bytes.size() > 1:
		on_received_byte_1.emit(packed_bytes[1])
	if packed_bytes.size() > 2:
		on_received_byte_2.emit(packed_bytes[2])
	if packed_bytes.size() > 3:
		on_received_byte_3.emit(packed_bytes[3])
	if packed_bytes.size() > 4:
		on_received_byte_4.emit(packed_bytes[4])
	if packed_bytes.size() > 5:
		on_received_byte_5.emit(packed_bytes[5])
	if packed_bytes.size() > 6:
		on_received_byte_6.emit(packed_bytes[6])
	if packed_bytes.size() > 7:
		on_received_byte_7.emit(packed_bytes[7])
