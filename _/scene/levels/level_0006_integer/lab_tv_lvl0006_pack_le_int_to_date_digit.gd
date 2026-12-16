class_name LabTvLvl0006PackLeIntToDateDigit
extends Node


@export var _digits_for_integer: IotFacade3dGroupOfDigit8Segment
@export var _digits_for_date: IotFacade3dGroupOfDigit8Segment

signal on_integer_updated(value_as_integer:int)

const INTEGER_DIGIT_COUNT := 10
const DATE_DIGIT_COUNT := 14


func push_in_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	if packed_bytes.size() != 4:
		return

	if _digits_for_integer == null:
		push_warning("_digits_for_integer is not assigned")
		return
	if _digits_for_date == null:
		push_warning("_digits_for_date is not assigned")
		return

	var integer_value := _decode_signed_int32_little_endian(packed_bytes)
	on_integer_updated.emit(integer_value)
	var integer_text := str(integer_value).pad_zeros(INTEGER_DIGIT_COUNT)
	if integer_text.length() > INTEGER_DIGIT_COUNT:
		integer_text = integer_text.substr(integer_text.length() - INTEGER_DIGIT_COUNT)
	if integer_value < 0:
		integer_text = "-" + integer_text
	else:
		integer_text = " " + integer_text
	_digits_for_integer.set_digit_text(integer_text)

	var date_text := get_date_as_yyyy_mm_dd_hh_mm_ss(integer_value)


	_digits_for_date.set_digit_text(date_text)


func _decode_signed_int32_little_endian(packed_bytes: PackedByteArray) -> int:
	var value := int(packed_bytes[0])
	value |= int(packed_bytes[1]) << 8
	value |= int(packed_bytes[2]) << 16
	value |= int(packed_bytes[3]) << 24
	if (value & 0x80000000) != 0:
		value -= 0x100000000
	return value


func get_date_as_yyyy_mm_dd_hh_mm_ss(seconds_since_1970_utc: int) -> String:
	var date_time := Time.get_datetime_dict_from_unix_time(seconds_since_1970_utc)
	var year := str(date_time.year).pad_zeros(4)
	var month := str(date_time.month).pad_zeros(2)
	var day := str(date_time.day).pad_zeros(2)
	var hour := str(date_time.hour).pad_zeros(2)
	var minute := str(date_time.minute).pad_zeros(2)
	var second := str(date_time.second).pad_zeros(2)
	var date_text := year + month + day + hour + minute + second

	if date_text.length() != DATE_DIGIT_COUNT:
		push_warning("Unexpected formatted date length: %d" % date_text.length())
	return date_text
