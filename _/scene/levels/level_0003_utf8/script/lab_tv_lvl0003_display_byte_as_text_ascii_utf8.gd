class_name LabTvLvl0003DisplayByteAsTextAsciiUtf8
extends Node

signal on_text_to_display_as_binary(text : String)
signal on_text_to_display_as_utf8(text : String)
signal on_text_to_display_as_ascii(text : String)

@export var _label_to_display_text_as_binary: Label

func _ready() -> void:
	on_text_to_display_as_binary.connect(_on_text_to_display)
	
func _on_text_to_display(text : String) -> void:
	if _label_to_display_text_as_binary:
		_label_to_display_text_as_binary.text = text

@export var _no_byte_error:String = "NONE"
@export var _too_much_byte_error:String = "TOO MUCH"

func push_in_bytes_to_parse(byte_array : PackedByteArray) -> void:
	var text = ""
	if len(byte_array)==0: 
		on_text_to_display_as_binary.emit(_no_byte_error)
		return 
	if len(byte_array)>1: 
		on_text_to_display_as_binary.emit(_too_much_byte_error)
		return 
	
	var byte = byte_array[0]
	if not text.is_empty():
		text += " "
	var binary_byte : String = String.num_int64(byte, 2)
	text += "0".repeat(8 - binary_byte.length()) + binary_byte
	on_text_to_display_as_binary.emit(text)
	on_text_to_display_as_utf8.emit(parse_utf8_char(byte))
	on_text_to_display_as_ascii.emit(parse_ascii_char(byte))


		
	


func parse_utf8_char(binary_byte: int) -> String:
	if binary_byte < 0 or binary_byte > 0xff:
		return "�"
	# A single byte can only form UTF-8 by itself when it is ASCII.
	# Continuation bytes and multi-byte leading bytes are incomplete here.
	if binary_byte < 0x20 or binary_byte > 0x7e:
		return "�"

	return String.chr(binary_byte)


func parse_ascii_char(binary_byte: int) -> String:
	if binary_byte < 0 or binary_byte > 0xff:
		return "�"
	if binary_byte < 0x20 or binary_byte > 0x7e:
		return "�"
	return String.chr(binary_byte)
