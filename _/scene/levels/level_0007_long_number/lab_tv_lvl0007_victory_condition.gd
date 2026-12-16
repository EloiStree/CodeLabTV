class_name LabTvLvl0007VictoryCondition
extends Node

#Hint:   18446677844303282175  /  -66229406269441
@export var long_int_64_bit_value: int =-66229406269441

@export var _level_loader:LabTvLoadPreviousNextFollowingLevel


@export var _victory_condition_met: bool = false

func push_in_last_long_found(long_value: int) -> void:
	if _victory_condition_met:
		return

	if long_value == long_int_64_bit_value:
		_victory_condition_met = true
		_level_loader.load_next_level_with_inspector_delay()
