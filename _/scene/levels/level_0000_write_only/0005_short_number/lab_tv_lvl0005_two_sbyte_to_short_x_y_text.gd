class_name LabTvLvl0005TwoSbyteToShortXyText
extends Node


signal on_sbyte_parsed_as_ushort(ushort_x:int, ushort_y:int)
signal on_formatted_text_updated(text:String)
signal on_formatted_text_binary_update(text_binary:String)

@export_multiline var _display_format: String = """
Byte X: {byte_x}
Byte Y: {byte_y}
SByte X: {sbyte_x}
SByte Y: {sbyte_y}
UShort X: {ushort_x}
UShort Y: {ushort_y}
Short X: {short_x}
Short Y: {short_y}
Percent X: {percent_x}
Percent Y: {percent_y}
"""

@export_multiline var _display_format_as_binary="""
Byte Received:
{byte_x} {byte_x_binary}
{byte_y} {byte_y_binary}

Unsigned Short:
{ushort_x} {ushort_x_binary}
{ushort_y} {ushort_y_binary}
 
Signed Short:
{short_x} {short_x_binary}
{short_y} {short_y_binary}
"""



func _to_binary8(value: int) -> String:
	var unsigned_value := value & 0xff
	var result := ""
	for bit_index in range(7, -1, -1):
		result += "1" if (unsigned_value & (1 << bit_index)) != 0 else "0"
		if bit_index == 4:
			result += " "
	return result


func _to_binary16(value: int) -> String:
	var unsigned_value := value & 0xffff
	var result := ""
	for bit_index in range(15, -1, -1):
		result += "1" if (unsigned_value & (1 << bit_index)) != 0 else "0"
		if bit_index == 8:
			result += " "
	return result


func _to_signed_percent(byte_value: int) -> float:
	var signed_byte := byte_value - 128
	if signed_byte < 0:
		return float(signed_byte) / 128.0
	if signed_byte > 0:
		return float(signed_byte) / 127.0
	return 0.0


func _to_signed_short(byte_value: int) -> int:
	var signed_byte := byte_value - 128
	if signed_byte < 0:
		return int((float(signed_byte) / 128.0) * 32768.0)
	if signed_byte > 0:
		return int((float(signed_byte) / 127.0) * 32767.0)
	return 0


func push_packed_byte_array(packed_array: PackedByteArray) -> void:
	if packed_array.size() == 2:
		var byte_x: int = packed_array[0]
		var byte_y: int = packed_array[1]
		var sbyte_x: int = byte_x - 128
		var sbyte_y: int = byte_y - 128
		var percent_x: float = _to_signed_percent(byte_x)
		var percent_y: float = _to_signed_percent(byte_y)
		var ushort_x: int = int((byte_x / 255.0) * 65535.0)
		var ushort_y: int = int((byte_y / 255.0) * 65535.0)
		var short_x: int = _to_signed_short(byte_x)
		var short_y: int = _to_signed_short(byte_y)

		var text = String(_display_format).format({
			"byte_x": byte_x,
			"byte_y": byte_y,
			"sbyte_x": sbyte_x,
			"sbyte_y": sbyte_y,
			"ushort_x": ushort_x,
			"ushort_y": ushort_y,
			"short_x": short_x,
			"short_y": short_y,
			"percent_x": "%.2f" % percent_x,
			"percent_y": "%.2f" % percent_y
		})

		on_sbyte_parsed_as_ushort.emit(ushort_x, ushort_y)
		on_formatted_text_updated.emit(text)


		var ushort_x_binary = _to_binary16(ushort_x)
		var ushort_y_binary = _to_binary16(ushort_y)
		var short_x_binary = _to_binary16(short_x)
		var short_y_binary = _to_binary16(short_y)
		var byte_x_binary = _to_binary8(byte_x)
		var byte_y_binary = _to_binary8(byte_y)

		var text_binary = String(_display_format_as_binary).format({
			"byte_x": byte_x,
			"byte_x_binary": byte_x_binary,
			"byte_y": byte_y,
			"byte_y_binary": byte_y_binary,
			"ushort_x": ushort_x,
			"ushort_x_binary": ushort_x_binary,
			"ushort_y": ushort_y,
			"ushort_y_binary": ushort_y_binary,
			"short_x": short_x,
			"short_x_binary": short_x_binary,
			"short_y": short_y,
			"short_y_binary": short_y_binary
		})

		on_formatted_text_binary_update.emit(text_binary)
