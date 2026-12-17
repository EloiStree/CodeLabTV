class_name LabTVLevel0008FourFloatFormat
extends Node

signal on_received_four_float_as_text_format(four_float_as_text: String)

@export_multiline var _format: String = \
"""
LX %.2f 
LY %.2f
RX %.2f
RY %.2f
"""

func push_in_four_float_as_text_format(left_x: float, left_y: float, right_x: float, right_y: float) -> void:
	var four_float_as_text := _format %([
		 left_x,
		 left_y,
		 right_x,
		 right_y,
	])
	on_received_four_float_as_text_format.emit(four_float_as_text)
