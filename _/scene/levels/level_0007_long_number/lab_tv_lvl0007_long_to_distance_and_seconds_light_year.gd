class_name LabTvLvl0007LongToDistanceAndSecondsLightYear
extends Node


signal on_time_past_in_seconds_as_string(time: String)
signal on_distance_in_kilometers_as_string(distance: String)
signal on_distance_as_light_years_as_string(distance: String)


@export var _long_light_speed_in_mm: int = 299792458000


func push_in_milllimeter_distance(distance_in_mm: int) -> void:
	var time_in_s: float = distance_in_mm / float(_long_light_speed_in_mm)
	on_time_past_in_seconds_as_string.emit(str(time_in_s))
	var distance_in_km: float = distance_in_mm / 1_000_000.0
	on_distance_in_kilometers_as_string.emit(str(distance_in_km))
	var distance_in_ly: float = distance_in_mm / (9.4607e18)
	on_distance_as_light_years_as_string.emit(str(distance_in_ly))
