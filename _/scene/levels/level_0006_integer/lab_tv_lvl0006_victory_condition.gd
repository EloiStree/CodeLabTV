class_name LabTvLvl0006VictoryCondition
extends Node

@export var _expected_seconds_utc:int=2147483646

@export var _level_loader:LabTvLoadPreviousNextFollowingLevel


@export var _victory_condition_met: bool = false

func push_in_integer_found(long_value: int) -> void:
	if _victory_condition_met:
		return

	if long_value == _expected_seconds_utc:
		_victory_condition_met = true
		_level_loader.load_next_level_with_inspector_delay()
