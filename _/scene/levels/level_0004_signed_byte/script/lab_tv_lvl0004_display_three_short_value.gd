class_name LabTvLvl0004DisplayThreeShortValue
extends Node


signal on_value_changed(text:String)


var _last_byte_0: int
var _last_byte_1: int
var _last_byte_2: int


func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:

	var new_byte_0: int
	var new_byte_1: int
	var new_byte_2: int
	if packed_bytes.size()> 0:
		new_byte_0 = packed_bytes[0]
	if packed_bytes.size()> 1:
		new_byte_1 = packed_bytes[1]
	if packed_bytes.size()> 2:
		new_byte_2 = packed_bytes[2]

	if new_byte_0 != _last_byte_0 or new_byte_1 != _last_byte_1 or new_byte_2 != _last_byte_2:
		_last_byte_0 = new_byte_0
		_last_byte_1 = new_byte_1
		_last_byte_2 = new_byte_2

	# """
	# -127 00000000
	# -127 00000000
	# -127 00000000
	# """

	var value_text: String = ""
	value_text += str(byte_255_to_int_127(_last_byte_0)) 
	value_text += " " + byte_255_to_signed_byte_binary(_last_byte_0) + "\n"
	value_text += str(byte_255_to_int_127(_last_byte_1)) 
	value_text += " " + byte_255_to_signed_byte_binary(_last_byte_1) + "\n"
	value_text += str(byte_255_to_int_127(_last_byte_2)) 
	value_text += " " + byte_255_to_signed_byte_binary(_last_byte_2) + "\n"
	on_value_changed.emit( value_text)
	

func byte_255_to_int_127(byte_value: int) -> int:
	return byte_value - 128

func byte_255_to_signed_byte_binary(byte_value: int) -> String:
	var byte_127:int = byte_255_to_int_127(byte_value)

	var byte_as_signed_byte_binary: String = ""
	for bit_index in range(7, -1, -1):
		byte_as_signed_byte_binary += str((byte_127 >> bit_index) & 1)
	return byte_as_signed_byte_binary
