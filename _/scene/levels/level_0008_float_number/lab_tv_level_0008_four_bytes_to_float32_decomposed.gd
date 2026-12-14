class_name LabTVLevel0008FourBytesToFloat32Decomposed
extends Node


signal on_float_decoded_by_godot_found(value: float)
signal on_float_decoded_by_godot_found_as_string(text_: String)
signal on_float_decoded_by_binary_format_splitted(sign: bool, value: int, exponent: int)
signal on_float_decoded_by_binary_format_as_string(text_: String)
signal on_wrong_format()


@export var _godot_float: float
@export var _binary_format_sign: bool
@export var _binary_format_value: int
@export var _binary_format_exponent: int



func push_in_four_bytes_pack(data: PackedByteArray) -> void:
	if data.size() != 4:
		on_wrong_format.emit()
		return

	var godot_float: float = data.decode_float(0)
	var dico_float: Dictionary = four_bytes_to_float32_components(data)

	_godot_float = godot_float
	_binary_format_sign = dico_float["sign"]
	_binary_format_value = dico_float["value"]
	_binary_format_exponent = dico_float["exponent"]

	on_float_decoded_by_binary_format_splitted.emit(
		dico_float["sign"], dico_float["value"], dico_float["exponent"]
	)
	on_float_decoded_by_binary_format_as_string.emit(
		"sign: %s, value: %d, exponent: %d" % [dico_float["sign"], dico_float["value"], dico_float["exponent"]]
	)
	on_float_decoded_by_godot_found.emit(godot_float)
	on_float_decoded_by_godot_found_as_string.emit(str(godot_float))


## Returns the raw IEEE 754 float32 fields:
## sign is true for negative, value is the 23-bit fraction/mantissa,
## and exponent is the 8-bit biased exponent.
func four_bytes_to_float32_components(data: PackedByteArray) -> Dictionary:
	var bits: int = data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)
	var is_negative: bool = ((bits >> 31) & 1) == 1
	var exponent: int = (bits >> 23) & 0xFF
	var value: int = bits & 0x7FFFFF
	return {"sign": is_negative, "value": value, "exponent": exponent}
