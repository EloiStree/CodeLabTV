class_name LabTVLevel0008ByteAsFourFloat
extends Node

signal on_float_x_y_left_received(x:float,y:float)
signal on_float_x_y_right_received(X:float,y:float)

signal on_float_left_right_x_y_received(left_x:float,left_y:float,right_x:float,right_y:float)

signal on_float_left_x(left_x:float)
signal on_float_left_y(left_y:float)
signal on_float_right_x(right_x:float)
signal on_float_right_y(right_y:float)


signal on_float_left_x_bytes(bytes:PackedByteArray)
signal on_float_left_y_bytes(bytes:PackedByteArray)
signal on_float_right_x_bytes(bytes:PackedByteArray)
signal on_float_right_y_bytes(bytes:PackedByteArray)


func push_in_packed_byte_array(data: PackedByteArray) -> void:
	if data.size() == 16:
		var first_four_bytes: PackedByteArray = data.slice(0, 4)
		var second_four_bytes: PackedByteArray = data.slice(4, 8)
		var third_four_bytes: PackedByteArray = data.slice(8, 12)
		var fourth_four_bytes: PackedByteArray = data.slice(12, 16)
		on_float_left_x_bytes.emit(first_four_bytes)
		on_float_left_y_bytes.emit(second_four_bytes)
		on_float_right_x_bytes.emit(third_four_bytes)
		on_float_right_y_bytes.emit(fourth_four_bytes)

		var first_float: float =0 
		var second_float: float =0
		var third_float: float =0
		var fourth_float: float =0
	
		if data.size() >= 4:
			first_float = data.decode_float(0)
		if data.size() >= 8:
			second_float = data.decode_float(4)
		if data.size() >= 12:
			third_float = data.decode_float(8)
		if data.size() >= 16:
			fourth_float = data.decode_float(12)
		
		on_float_x_y_left_received.emit(first_float, second_float)
		on_float_x_y_right_received.emit(third_float, fourth_float)
		on_float_left_right_x_y_received.emit(first_float, second_float, third_float, fourth_float)
		on_float_left_x.emit(first_float)
		on_float_left_y.emit(second_float)
		on_float_right_x.emit(third_float)
		on_float_right_y.emit(fourth_float)
