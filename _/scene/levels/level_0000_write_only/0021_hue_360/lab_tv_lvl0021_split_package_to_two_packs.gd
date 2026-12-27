class_name LabTVLvl0021SplitPackageToTwoPacks
extends Node



signal on_packed_byte_array_for_58_first_leds(first_pack: PackedByteArray)
signal on_packed_byte_array_for_remaining_leds(second_pack: PackedByteArray)

@export var _leds_count:int=58
@export var _byte_per_led:int=3



func push_in_packed_byte_array_to_split(pack: PackedByteArray) -> void:
	var first_pack: PackedByteArray = PackedByteArray()
	var second_pack: PackedByteArray = PackedByteArray()
	if pack.size() <= _leds_count * _byte_per_led:
		first_pack = pack
	else:
		var total_bytes: int = _leds_count * _byte_per_led
		first_pack = pack.slice(0, total_bytes)
		second_pack = pack.slice(total_bytes, pack.size())
	on_packed_byte_array_for_58_first_leds.emit(first_pack)
	on_packed_byte_array_for_remaining_leds.emit(second_pack)
	
