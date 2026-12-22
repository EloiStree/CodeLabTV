class_name LabTvLevel0010VictoryCondition
extends Node


@export var _string_unicode_to_find:String = "🍻"
@export var _load_scene_on_victory: LabTvLoadPreviousNextFollowingLevel
var _victory_achieved: bool = false

func push_in_text_to_verify(text:String):
	if _victory_achieved:
		return 
		
	if text==_string_unicode_to_find :
		_victory_achieved = true
		_load_scene_on_victory.load_next_level_with_inspector_delay()
