class_name LabTVLvl0009VictoryCondition
extends Node



@export var _level_loader:LabTvLoadPreviousNextFollowingLevel

@export var _condition_move_forward: bool = false
@export var _condition_move_backward: bool = false
@export var _condition_turn_left: bool = false
@export var _condition_turn_right: bool = false
@export var _condition_full_left: bool = false
@export var _condition_full_right: bool = false


@export var _condition_victory: bool = false


func push_in_two_float(left_motor_value: float, right_motor_value: float) -> void:
	if _condition_victory:
		return
	if not _condition_move_forward:

		if left_motor_value > 0.1 and right_motor_value > 0.1:
			_condition_move_forward = true
		return

	if not _condition_move_backward:
		if left_motor_value < -0.1 and right_motor_value < -0.1:
			_condition_move_backward = true
		return

	if not _condition_turn_left:
		if left_motor_value == 0.0 and right_motor_value > 0.1:
			_condition_turn_left = true
		return

	if not _condition_turn_right:
		if left_motor_value > 0.1 and right_motor_value == 0.0:
			_condition_turn_right = true
		return

	if not _condition_full_left:
		if left_motor_value < -0.1 and right_motor_value > 0.1:
			_condition_full_left = true
		return

	if not _condition_full_right:
		if left_motor_value > 0.1 and right_motor_value < -0.1:
			_condition_full_right = true
		return

	_condition_victory = true
	if _level_loader:
		_level_loader.load_next_level_with_inspector_delay()
