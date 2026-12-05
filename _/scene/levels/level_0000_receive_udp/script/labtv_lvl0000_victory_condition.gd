class_name LabTvLvl0000VictoryCondition
extends Node


signal on_condition_completed

@export var _expected_message_as_utf8_string:String ="Hello World"
@export var _level_loader:LabTvLoadPreviousNextFollowingLevel
var _condition_completed:bool = false

func push_in_byte_received(bytes:PackedByteArray):
	if not _condition_completed:
		var received_message = bytes.get_string_from_utf8()
		if received_message == _expected_message_as_utf8_string:
			_condition_completed = true
			on_condition_completed.emit()
			if _level_loader:
				_level_loader.load_next_level_with_inspector_delay()
