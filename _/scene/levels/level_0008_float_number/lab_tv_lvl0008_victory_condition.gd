class_name LabTvLvl0008VictoryCondition
extends Node

#Hint:   -0.5,-0.5,0.5,0.5,

@export var _expected_left_x:int =-50
@export var _expected_left_y:int =-50
@export var _expected_right_x:int =50
@export var _expected_right_y:int =50



@export var _level_loader:LabTvLoadPreviousNextFollowingLevel


@export var _victory_condition_met: bool = false

func push_in_four_float_value_left_right_x_y(left_x: float, left_y: float, right_x: float, right_y: float) -> void:
	if _victory_condition_met:
		return
	var rounded_left_x :int= left_x *100.0
	var rounded_left_y :int= left_y *100.0
	var rounded_right_x :int= right_x *100.0
	var rounded_right_y :int= right_y *100.0

	if rounded_left_x == _expected_left_x and rounded_left_y == _expected_left_y and rounded_right_x == _expected_right_x and rounded_right_y == _expected_right_y:
		_victory_condition_met = true
		_level_loader.load_next_level_with_inspector_delay()
