class_name LabTvLvl0001ByteToTrueOrFalse
extends Node


@export var _last_value : bool
signal on_too_much_bytes()
signal on_byte_is_true()
signal on_byte_is_false()
signal on_byte_value_updated(value:bool)
signal on_byte_value_changed(value:bool)

signal on_byte_value_inversed_updated(value:bool)

var _set_as_false_at_start:bool = true

func _ready() -> void:
	if _set_as_false_at_start:
		push_in_bytes(PackedByteArray([0]))
	

func push_in_bytes(bytes:PackedByteArray):
	if len(bytes)==0:
		return

	if len(bytes)>1:
		on_too_much_bytes.emit()
		return

	var value_of_byte:int = int(bytes[0])
	var value_as_bool:bool = value_of_byte != 0
	on_byte_value_updated.emit(value_as_bool)
	on_byte_value_inversed_updated.emit(not value_as_bool)
	
	if value_as_bool != _last_value:
		_last_value = value_as_bool
		on_byte_value_changed.emit(value_as_bool)
	if value_as_bool:
		on_byte_is_true.emit()
	else:
		on_byte_is_false.emit()
