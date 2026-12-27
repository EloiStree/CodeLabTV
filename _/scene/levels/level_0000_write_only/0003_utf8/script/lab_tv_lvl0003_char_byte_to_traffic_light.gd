class_name LabTvLvl0003CharByteToTrafficLight
extends Node


signal on_turn_on_off_led_red(turn_on:bool)
signal on_turn_on_off_led_yellow(turn_on:bool)
signal on_turn_on_off_led_green(turn_on:bool)


func push_in_packed_byte_array(bytes:PackedByteArray):

	if bytes.size() == 0:
		turn_all_off()
		return
	
	if bytes.size() > 1:
		turn_all_off()
		return

	var byte_received = bytes[0]
	if byte_received < 0x20 or byte_received == 0x7f:
		return
		
	var byte_as_char_utf8 = char(byte_received)

	match byte_as_char_utf8:
		"r":
			on_turn_on_off_led_red.emit(false)
		"R":
			on_turn_on_off_led_red.emit(true)
		"y":
			on_turn_on_off_led_yellow.emit(false)
		"Y":
			on_turn_on_off_led_yellow.emit(true)
		"g":
			on_turn_on_off_led_green.emit(false)
		"G":
			on_turn_on_off_led_green.emit(true)
		"0":
			turn_all_off()
		"1":
			turn_all_on()
		"_":
			pass



func turn_traffic_light(red:bool, yellow:bool, green:bool):
	on_turn_on_off_led_red.emit(red)
	on_turn_on_off_led_yellow.emit(yellow)
	on_turn_on_off_led_green.emit(green)


func turn_all_off():
	on_turn_on_off_led_red.emit(false)
	on_turn_on_off_led_yellow.emit(false)
	on_turn_on_off_led_green.emit(false)

func turn_all_on():
	on_turn_on_off_led_red.emit(true)
	on_turn_on_off_led_yellow.emit(true)
	on_turn_on_off_led_green.emit(true)
