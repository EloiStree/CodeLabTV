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


	

	# Decode only complete, valid UTF-8 sequences to avoid parser errors.
	var valid_utf8 := PackedByteArray()
	var i := 0
	while i < byte_array.size():
		var first := byte_array[i]
		var length := 0
		if first <= 0x7f:
			length = 1
		elif first >= 0xc2 and first <= 0xdf:
			length = 2
		elif first >= 0xe0 and first <= 0xef:
			length = 3
		elif first >= 0xf0 and first <= 0xf4:
			length = 4

		var valid := length > 0 and i + length <= byte_array.size()
		if valid and length > 1:
			var second := byte_array[i + 1]
			valid = second >= 0x80 and second <= 0xbf
			if first == 0xe0:
				valid = valid and second >= 0xa0
			elif first == 0xed:
				valid = valid and second <= 0x9f
			elif first == 0xf0:
				valid = valid and second >= 0x90
			elif first == 0xf4:
				valid = valid and second <= 0x8f
			for offset in range(2, length):
				if byte_array[i + offset] < 0x80 or byte_array[i + offset] > 0xbf:
					valid = false
		if valid:
			for offset in range(length):
				valid_utf8.append(byte_array[i + offset])
			i += length
		else:
			valid_utf8.append(0x5f)
			i += 1

	var text_as_utf8 = valid_utf8.get_string_from_utf8()
	on_text_to_display_as_utf8.emit(text_as_utf8)
