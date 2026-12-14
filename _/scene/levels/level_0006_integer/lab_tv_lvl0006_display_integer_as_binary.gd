class_name LabTvLvl0006DisplayIntegerAsBinary
extends Node


signal on_formatted_text_updated(text: String)




@export_multiline var _text_format: String="""
Byte: {b0} {b1} {b2} {b3} 
LE: {little_endian_hexa} - {little_endian_binary}
BE: {big_endian_hexa} - {big_endian_binary}
Int/UInt: {int} / {uint}
"""



func _byte_as_binary(value: int) -> String:
	var result := ""
	for bit_index in range(7, -1, -1):
		result += "1" if (value & (1 << bit_index)) != 0 else "0"
	return result

func _integer_as_binary(value: int) -> String:
	var result := ""
	var found_one := false
	for bit_index in range(31, -1, -1):
		var bit := "1" if (value & (1 << bit_index)) != 0 else "0"
		if bit == "1":
			found_one = true
		if found_one:
			result += bit
	return result if found_one else "0"


func push_in_packed_byte_array(packed_array: PackedByteArray) -> void:
	if packed_array.size() == 4:
		var byte0 := int(packed_array[0])
		var byte1 := int(packed_array[1])
		var byte2 := int(packed_array[2])
		var byte3 := int(packed_array[3])
		
		var unsigned_integer_as_little_endian_32_bit: int = (
			byte0
			| (byte1 << 8)
			| (byte2 << 16)
			| (byte3 << 24)
		)
		var signed_integer_as_little_endian_32_bit: int = (
			unsigned_integer_as_little_endian_32_bit
			if unsigned_integer_as_little_endian_32_bit < 0x80000000
			else unsigned_integer_as_little_endian_32_bit - 0x100000000
		)
		
		var binary0 := _byte_as_binary(byte0)
		var binary1 := _byte_as_binary(byte1)
		var binary2 := _byte_as_binary(byte2)
		var binary3 := _byte_as_binary(byte3)
		var little_endian_binary := "%s %s %s %s" % [binary0, binary1, binary2, binary3]
		var big_endian_binary := "%s %s %s %s" % [binary3, binary2, binary1, binary0]
		var text := _text_format.format({
			"b0": byte0,
			"b1": byte1,
			"b2": byte2,
			"b3": byte3,
			"b0_binary": binary0,
			"b1_binary": binary1,
			"b2_binary": binary2,
			"b3_binary": binary3,
			"uint": unsigned_integer_as_little_endian_32_bit,
			"int": signed_integer_as_little_endian_32_bit,
			"integer_binary_from_little_endian": _integer_as_binary(signed_integer_as_little_endian_32_bit),
			"little_endian_hexa": "%02X %02X %02X %02X" % [byte0, byte1, byte2, byte3],
			"little_endian_binary": little_endian_binary,
			"big_endian_hexa": "%02X %02X %02X %02X" % [byte3, byte2, byte1, byte0],
			"big_endian_binary": big_endian_binary
		})
		on_formatted_text_updated.emit(text)
