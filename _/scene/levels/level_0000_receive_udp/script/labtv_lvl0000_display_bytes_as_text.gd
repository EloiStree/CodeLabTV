class_name LabTvLvl0000DisplayBytesAsText
extends Node

signal on_text_to_display_as_binary(text : String)
signal on_text_to_display_as_utf8(text:String)

@export var _label_to_display_text_as_binary: Label
@export var _label_to_display_text_as_utf8: Label

func _ready() -> void:
	on_text_to_display_as_binary.connect(_on_text_to_display)
	on_text_to_display_as_utf8.connect(_on_text_to_display_utf8)

func _on_text_to_display(text : String) -> void:
	if _label_to_display_text_as_binary:
		_label_to_display_text_as_binary.text = text

func _on_text_to_display_utf8(text : String) -> void:
	if _label_to_display_text_as_utf8:
		_label_to_display_text_as_utf8.text = text


func push_in_bytes_to_parse(byte_array : PackedByteArray) -> void:
	var text = ""
	for byte in byte_array:
		if not text.is_empty():
			text += " "
		var binary_byte = String.num_int64(byte, 2)
		text += "0".repeat(8 - binary_byte.length()) + binary_byte
	on_text_to_display_as_binary.emit(text)


	# Decode each byte with parse_utf8_char.
	var text_as_utf8 := ""
	for byte in byte_array:
		text_as_utf8 += parse_utf8_char(byte)
	on_text_to_display_as_utf8.emit(text_as_utf8)


func parse_utf8_char(binary_byte: int) -> String:
	if binary_byte >= int(0b10000000):
		return "�"
	if binary_byte < 0 or binary_byte > 0xff:
		return "�"
	# A single byte can only form UTF-8 by itself when it is ASCII.
	# Continuation bytes and multi-byte leading bytes are incomplete here.
	if binary_byte < 0x20 or binary_byte > 0x7e:
		return "�"
	return String.chr(binary_byte)
