class_name LabTvLvl0004VictoryCondition
extends Node




@export var _level_loader:LabTvLoadPreviousNextFollowingLevel

@export var _point_a_center: Node3D
@export var _point_a_radius: Node3D
@export var _point_b_center: Node3D	
@export var _point_b_radius: Node3D 


var _victory: bool = false



func _process(delta: float) -> void:
	if _victory:
		return
	
	var sphere_a_radius := _point_a_radius.global_transform.origin.distance_to(_point_a_center.global_transform.origin)
	var sphere_b_radius := _point_b_radius.global_transform.origin.distance_to(_point_b_center.global_transform.origin)
	var sphere_distance_a_b := _point_a_center.global_transform.origin.distance_to(_point_b_center.global_transform.origin)

	var are_spheres_touching := sphere_distance_a_b <= (sphere_a_radius + sphere_b_radius)
	if are_spheres_touching:
		_victory = true
		_level_loader.load_next_level_with_inspector_delay()
