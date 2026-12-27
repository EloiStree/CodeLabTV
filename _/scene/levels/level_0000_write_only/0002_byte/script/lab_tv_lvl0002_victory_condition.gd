class_name LabTvLvl0002VictoryCondition
extends Node


signal on_success_index_changed(new_index: int)
signal on_success_index_changed_as_string(new_index_as_string: String)
signal on_byte_as_binary_received(byte_as_binary: String)

@export var _level_loader:LabTvLoadPreviousNextFollowingLevel


@export var _expected_byte_order:Array[String]=[
"00000001",
"00000010",
"11111100",
"01100000",
"11011010",
"11110010",
"01100110",
"10110110",
"10111110",
"11100000",
"11111110",
"11110110",]


var _index_of_success: int = 0
var _victory: bool = false

func push_received_byte(byte_value: PackedByteArray):

	if byte_value.size() == 0:
		return
	var byte_received: int = byte_value[0]
	
	if _victory:
		return		
	var byte_as_string: String = String.num_int64(byte_received, 2).lpad(8, "0")
	emit_signal("on_byte_as_binary_received", byte_as_string)
	if byte_as_string == _expected_byte_order[_index_of_success]:
		_index_of_success += 1
		emit_signal("on_success_index_changed", _index_of_success)
		emit_signal("on_success_index_changed_as_string", str(_index_of_success))
	else:
		_index_of_success = 0
		emit_signal("on_success_index_changed", _index_of_success)
		emit_signal("on_success_index_changed_as_string", str(_index_of_success))
	
	if _index_of_success >= _expected_byte_order.size():
		_victory = true
		_level_loader.load_next_level_with_inspector_delay()
