class_name LabTVLevel0024PackedByteSplitter
extends Node


signal on_first_integer_found(integer: int)
signal on_second_integer_found(integer: int)
signal on_byte_integer_found(byte: int)


func push_in_packed_byte_array_to_split(pack :PackedByteArray):


	var size :int= pack.size()
	var first_integer :int=0
	var second_integer :int=0
	var byte_integer :int=0
	
	if size >= 4:
		first_integer = pack.decode_u32(0)
		on_first_integer_found.emit(first_integer)
	if size >= 8:
		second_integer = pack.decode_u32(4)
		on_second_integer_found.emit(second_integer)
	if size >= 9:
		byte_integer = pack[8]
		on_byte_integer_found.emit(byte_integer)
		
