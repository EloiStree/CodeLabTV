class_name LabTvLoadPreviousNextFollowingLevel
extends Node

signal on_next_level_start_timer(seconds:float)
signal on_next_level_end_timer()
signal on_next_level_called_before_loading()

signal on_previous_level_called_before_loading()
signal on_previous_level_start_timer(seconds:float)
signal on_previous_level_end_timer()


@export_file("*.tscn") var _previous_level_to_load:String
@export_file("*.tscn") var _next_level_to_load:String
@export var _default_delay_to_load_next_level:float = 2.0
@export var _default_delay_to_load_previous_level:float = 2.0

var _load_level_is_already_called:bool=false

func _init() -> void:
	## Just to be sure
	_load_level_is_already_called=false

func _ready() -> void:
	## Just to be sure
	_load_level_is_already_called=false
	
func load_previous_level_without_timer():
	_load_level_is_already_called=true
	if _previous_level_to_load:
		on_previous_level_called_before_loading.emit()
		get_tree().change_scene_to_file(_previous_level_to_load)

func load_previous_level_with_inspector_delay():
	if _load_level_is_already_called:
		return
	load_previous_level_in_seconds(_default_delay_to_load_previous_level)

func load_previous_level_in_seconds(seconds:float = _default_delay_to_load_previous_level):
	if _load_level_is_already_called:
		return
	_load_level_is_already_called=true
	on_previous_level_start_timer.emit(seconds)
	await get_tree().create_timer(seconds).timeout
	on_previous_level_end_timer.emit()
	load_previous_level_without_timer()


func load_next_level_without_timer():
	_load_level_is_already_called=true
	if _next_level_to_load:
		on_next_level_called_before_loading.emit()
		get_tree().change_scene_to_file(_next_level_to_load)
	else:
		push_error("Next level to load is not set.")

func load_next_level_with_inspector_delay():
	load_next_level_in_seconds(_default_delay_to_load_next_level)

func load_next_level_in_seconds(seconds:float = _default_delay_to_load_next_level):
	if _load_level_is_already_called:
		return
	_load_level_is_already_called=true
	on_next_level_start_timer.emit(seconds)
	await get_tree().create_timer(seconds).timeout
	on_next_level_end_timer.emit()
	load_next_level_without_timer()
