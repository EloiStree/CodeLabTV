class_name LabTvLvl0017VictoryCondition
extends Node




var _victory_condition_met: bool = false
@export var _load_next_level: LabTvLoadPreviousNextFollowingLevel

func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:

	if _victory_condition_met:
		return
	if packed_bytes.size() ==25:
		if not is_cell_full_intensity(packed_bytes[12]):
			return
		if not is_border_cells_are_half_intensity(packed_bytes):
			return 
		if not is_around_center_celles_are_to_no_intensity(packed_bytes):
			return
	_victory_condition_met = true
	if _load_next_level:
		_load_next_level.load_next_level_with_inspector_delay()


func is_cell_full_intensity(byte:int) -> bool:
	if byte == 255:
		return true
	return false

func is_zero(byte:int) -> bool:
	if byte == 0:
		return true
	return false

func is_around_center(byte:int) -> bool:
	if byte >100 and byte < 150:
		return true
	return false

func is_around_center_celles_are_to_no_intensity(packed_bytes: PackedByteArray) -> bool:
	var around_center_indices = [6, 7, 8, 11, 13, 16, 17, 18]
	for i in around_center_indices:
		if not is_zero(packed_bytes[i]):
			return false
	return true

func is_border_cells_are_half_intensity(packed_bytes: PackedByteArray) -> bool:
	var border_indices = [0, 1, 2, 3, 4, 5, 9, 10, 14, 15, 19, 20, 21, 22, 23, 24]
	for i in border_indices:
		if packed_bytes[i] < 100 or packed_bytes[i] > 150:
			return false
	return true
	
