class_name LabTVLevel0022VictoryCondition
extends Node



signal on_victory_condition_met()

@export var _load_scene: LabTvLoadPreviousNextFollowingLevel
var _victory_condition_met: bool = false

func push_in_packed_byte_array_to_check_victory(packed_byte_array: PackedByteArray) :

	if _victory_condition_met:
		return

	if packed_byte_array.size() >=300:
		var first_byte_r = packed_byte_array[0]
		var first_byte_g = packed_byte_array[1]
		var first_byte_b = packed_byte_array[2]
		var last_byte_r = packed_byte_array[packed_byte_array.size() - 3]
		var last_byte_g = packed_byte_array[packed_byte_array.size() - 2]
		var last_byte_b = packed_byte_array[packed_byte_array.size() - 1]
		#print("First byte RGB: ", first_byte_r, ", ", first_byte_g, ", ", first_byte_b)
		#print("Last byte RGB: ", last_byte_r, ", ", last_byte_g, ", ", last_byte_b)
		if first_byte_r == 255 and first_byte_g == 255 and first_byte_b == 0 :
			if last_byte_r == 255 and last_byte_g == 0 and last_byte_b == 0:
				_victory_condition_met = true
				_load_scene.load_next_level_with_inspector_delay()
				on_victory_condition_met.emit()
