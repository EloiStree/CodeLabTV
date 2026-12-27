## To succeed player need to learn to blink three time under one seconds
## if bytes is 0 false
## else true

class_name LabTvLvl0001VictoryCondition
extends Node

@export var _level_loader:LabTvLoadPreviousNextFollowingLevel

@export var _counter_condition_of_victory:int = 3
@export var _time_limit:float = 1.0
@export var _last_received_value:int = 0

var _blink_times_queue: Array[float] = []

func push_bytes_for_player(bytes:PackedByteArray):
	if len(bytes) >1 or len(bytes) == 0:
		return 
	var value_of_byte:int = int(bytes[0])
	if value_of_byte != _last_received_value:
		if value_of_byte != 0:
			var now: float = Time.get_ticks_msec() / 1000.0
			_blink_times_queue.append(now)
			var queue_size:int = _blink_times_queue.size()
			## foreach inversed
			for i in range(queue_size - 1, -1, -1):
				if now - _blink_times_queue[i] > _time_limit:
					_blink_times_queue.remove_at(i)
		
			if _blink_times_queue.size() >= _counter_condition_of_victory:
				if _level_loader:
					_level_loader.load_next_level_with_inspector_delay()
