class_name LabTVLevel0008FourBytesToFloat32Decomposed
extends Node

signal on_display_text_format(text_: String)

@export var _godot_float: float
@export var _binary_format_sign: bool
@export var _binary_format_value: int
@export var _binary_format_exponent: int

@export_multiline var _display_text_format: String = """
encode_float / decode_float
Float: {value_as_float}
Little-endian bytes: {le_bytes_hexa}
Big-endian bytes: {be_bytes_hexa}
Bytes in binary: {binary_of_float32}

IEEE 754 float32 (sign | exponent | fraction):
{float_as_binary_archi_format}
Sign: {sign}
Biased exponent: {exponent}
Fraction: {value}

{classification}
"""


func push_in_four_bytes_pack(data: PackedByteArray) -> void:
	if data.size() != 4:
		push_warning("Expected exactly four bytes.")
		return

	# Decode the little-endian bytes as a Godot float.
	_godot_float = data.decode_float(0)

	var components: Dictionary = _four_bytes_to_float32_components(data)
	_binary_format_sign = components["sign"]
	_binary_format_value = components["value"]
	_binary_format_exponent = components["exponent"]

	var little_endian_binary: PackedStringArray = []
	var big_endian_binary: PackedStringArray = []

	for byte in data:
		little_endian_binary.append(_to_binary(byte, 8))

	for i in range(3, -1, -1):
		big_endian_binary.append(_to_binary(data[i], 8))

	var be_hexa: PackedStringArray = []
	for i in range(3, -1, -1):
		be_hexa.append("%02X" % data[i])

	var to_display: String = _display_text_format
	to_display = to_display.replace(
		"{value_as_float}",
		str(_godot_float)
	)
	to_display = to_display.replace(
		"{le_bytes_hexa}",
		"%02X %02X %02X %02X" % [data[0], data[1], data[2], data[3]]
	)
	to_display = to_display.replace(
		"{be_bytes_hexa}",
		" ".join(be_hexa)
	)
	to_display = to_display.replace(
		"{binary_of_float32}",
		" ".join(little_endian_binary)
	)
	to_display = to_display.replace(
		"{float_as_binary_archi_format}",
		_split_binary_part_of_float_as_archi_format(
			_binary_format_sign,
			_binary_format_exponent,
			_binary_format_value
		)
	)
	to_display = to_display.replace(
		"{sign}",
		"1 (negative)" if _binary_format_sign else "0 (positive)"
	)
	to_display = to_display.replace(
		"{value}",
		str(_binary_format_value)
	)
	to_display = to_display.replace(
		"{exponent}",
		str(_binary_format_exponent)
	)
	to_display = to_display.replace(
		"{classification}",
		_describe_float(_binary_format_exponent, _binary_format_value)
	)

	on_display_text_format.emit(to_display)


## Extract the IEEE 754 fields from four little-endian bytes.
func _four_bytes_to_float32_components(data: PackedByteArray) -> Dictionary:
	var bits: int = (
		data[0]
		| (data[1] << 8)
		| (data[2] << 16)
		| (data[3] << 24)
	)

	return {
		"sign": ((bits >> 31) & 1) == 1,
		"value": bits & 0x7FFFFF,
		"exponent": (bits >> 23) & 0xFF,
	}


func _split_binary_part_of_float_as_archi_format(
	sign: bool,
	exponent: int,
	fraction: int
) -> String:
	return "%s | %s | %s" % [
		"1" if sign else "0",
		_to_binary(exponent, 8),
		_to_binary(fraction, 23),
	]


func _to_binary(number: int, width: int) -> String:
	var result: String = ""
	for bit in range(width - 1, -1, -1):
		result += str((number >> bit) & 1)
	return result


func _describe_float(exponent: int, fraction: int) -> String:
	if exponent == 0:
		if fraction == 0:
			return "Classification: zero"
		return (
            "Classification: subnormal\n"
			+ "Value = (-1)^sign × (fraction / 2^23) × 2^-126"
		)

	if exponent == 255:
		if fraction == 0:
			return "Classification: infinity"
		return "Classification: NaN"

	var unbiased_exponent: int = exponent - 127
	return (
        "Classification: normal\n"
		+ "Unbiased exponent: %d\n" % unbiased_exponent
		+ "Value = (-1)^sign × (1 + fraction / 2^23) × 2^"
		+ "(%d)" % unbiased_exponent
	)
