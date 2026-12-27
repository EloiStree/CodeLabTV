class_name LabTvLevel0010BytesToDisplayDebug
extends Node


signal on_text_to_display(text: String)

@export var _label_to_display: Label




func push_in_char_received(text: String) -> void:
	if text.is_empty():
		return

	var received_char: String = text[0]
	var codepoint: int = received_char.unicode_at(0)
	var codepoint_hex: String = String.num_int64(codepoint, 16).to_upper().pad_zeros(4)
	var as_four_byte_0_to_255 :PackedByteArray = PackedByteArray()
	for i in received_char.to_utf32_buffer():
		as_four_byte_0_to_255.append(i & 0xFF)
	var debug_text: String = (
		"Received: \"%s\"
		%s %s %s %s
		U+%s (%d)
		UTF8: %s"
	) % [
		received_char,
		as_four_byte_0_to_255[0],
		as_four_byte_0_to_255[1],
		as_four_byte_0_to_255[2],
		as_four_byte_0_to_255[3],
		codepoint_hex,
		codepoint,
		received_char.to_utf8_buffer().hex_encode(),
	]

	if is_instance_valid(_label_to_display):
		_label_to_display.text = debug_text
	on_text_to_display.emit(debug_text)


func convert_char_to_integer_index_unicode(character: String) -> int:
	if not character.is_empty():
		return character.unicode_at(0)
	return -1

# Entité HTML:	&#127866;&#x1F37A;
# Encodage UTF-8:	0xF0 0x9F 0x8D 0xBA
# Encodage UTF-16:	0xD83C 0xDF7A
# Encodage UTF-32:	
