class_name LabTvLvl0005VictoryCondition
extends Node




@export var _level_loader:LabTvLoadPreviousNextFollowingLevel

@export var _x_ushort_expected: int
@export var _y_ushort_expected: int
var _victory: bool = false


func check_victory(x_ushort: int, y_ushort: int) -> void:
	if _victory:
		return
	if x_ushort == _x_ushort_expected and y_ushort == _y_ushort_expected:
		_victory = true
		_level_loader.load_next_level_with_inspector_delay()
