class_name LabTvLvl0007PackedByteArrayToLong
extends Node


signal on_long_little_endian_updated(long_value: int)
signal on_long_little_endian_updated_as_string(text_: String)
signal on_ulong_little_endian_updated_as_string(text_: String)
signal on_little_endian_binary_format_as_string(text_: String)


static func long_to_ulong_string(long_value: int) -> String:
	if long_value >= 0:
		return str(long_value)

	var half_value: int = (long_value >> 1) & 0x7fffffffffffffff
	@warning_ignore("integer_division")
	var quotient: int = half_value / 5
	var remainder: int = (half_value % 5) * 2 + (long_value & 1)
	return str(quotient) + str(remainder)


static func long_to_little_endian_binary_string(long_value: int) -> String:
	var bytes: PackedStringArray = []
	for byte_index in range(8):
		var byte_bits: String = ""
		for bit_index in range(7, -1, -1):
			byte_bits += str((long_value >> (byte_index * 8 + bit_index)) & 1)
		bytes.append(byte_bits)
	return " ".join(bytes)



func push_in_packed_byte_array(packed_array: PackedByteArray) -> void:
	if packed_array.size() == 8:
		var long_value: int = packed_array.decode_s64(0)
		on_long_little_endian_updated.emit(long_value)
		on_long_little_endian_updated_as_string.emit(str(long_value))

		on_ulong_little_endian_updated_as_string.emit(long_to_ulong_string(long_value))
		on_little_endian_binary_format_as_string.emit(long_to_little_endian_binary_string(long_value))
	
