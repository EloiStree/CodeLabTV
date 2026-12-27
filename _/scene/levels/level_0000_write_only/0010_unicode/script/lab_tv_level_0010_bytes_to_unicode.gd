class_name LabTVLevel0010BytesToUnicode
extends Node


signal on_parsed_string(parsed_string: String)
signal on_error_while_parsing()

func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	#print("received:", packed_bytes)
	if packed_bytes.size() != 4:
		packed_bytes.resize(4)

	var codepoint: int = packed_bytes[0] | (packed_bytes[1] << 8) \
		| (packed_bytes[2] << 16) | (packed_bytes[3] << 24)
	#print("codepoint:", codepoint)
	if codepoint > 0x10FFFF or (codepoint >= 0xD800 and codepoint <= 0xDFFF):
		#print("invalid codepoint:", codepoint)
		on_error_while_parsing.emit()
		return

	var unicode_string: String = String.chr(codepoint)
	on_parsed_string.emit(unicode_string)
