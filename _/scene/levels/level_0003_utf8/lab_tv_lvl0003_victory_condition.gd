class_name LabTvLvl0003VictoryCondition
extends Node


signal on_success_index_changed(new_index: int)
signal on_success_index_changed_as_string(new_index_as_string: String)
signal on_byte_as_binary_received(byte_as_binary: String)

@export var _level_loader:LabTvLoadPreviousNextFollowingLevel


@export var _expected_byte_order_as_utf8_char:Array[String]=[
"R",
"r",
"Y",
"y",
"G",
"g",
"Y",
"y",
"R",
"r",
"1",
"0"]


var _index_of_success: int = 0
var _victory: bool = false

func push_received_byte(byte_value: PackedByteArray):

	if byte_value.size() == 0:
		return
	var byte_received: int = byte_value[0]
	
	if _victory:
		return		
	var byte_as_string: String = String.num_int64(byte_received, 2).lpad(8, "0")
	var byte_as_char: String = parse_utf8_char(byte_received)
	emit_signal("on_byte_as_binary_received", byte_as_string)
	if byte_as_char == _expected_byte_order_as_utf8_char[_index_of_success]:
		_index_of_success += 1
		emit_signal("on_success_index_changed", _index_of_success)
		emit_signal("on_success_index_changed_as_string", str(_index_of_success))
	else:
		_index_of_success = 0
		emit_signal("on_success_index_changed", _index_of_success)
		emit_signal("on_success_index_changed_as_string", str(_index_of_success))
	
	if _index_of_success >= _expected_byte_order_as_utf8_char.size():
		_victory = true
		_level_loader.load_next_level_with_inspector_delay()

func parse_utf8_char(binary_byte: int) -> String:
	if binary_byte >= int(0b10000000):
		return "�"
	if binary_byte < 0 or binary_byte > 0xff:
		return "�"
	# A single byte can only form UTF-8 by itself when it is ASCII.
	# Continuation bytes and multi-byte leading bytes are incomplete here.
	if binary_byte < 0x20 or binary_byte > 0x7e:
		return "�"
	return String.chr(binary_byte)
