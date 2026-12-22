class_name LabTvLevel0010SubviewToBlackWhiteTexture
extends Node


signal on_refresh_texture_updated(texture: Texture2D)
signal on_packed_byte_black_and_white_binary(packed_bytes: PackedByteArray)

@export var _subview_node:SubViewport

@export var _threshold_grayscale: float = 0.5


@export var _texture_rectangle: TextureRect


func _ready() -> void:
	if is_instance_valid(_subview_node):
		_subview_node.render_target_update_mode = SubViewport.UPDATE_ALWAYS


func refresh_texture() -> void:
	if not is_instance_valid(_subview_node):
		return

	await RenderingServer.frame_post_draw
	var image: Image = _subview_node.get_texture().get_image()
	if image.is_empty():
		return

	for y in range(image.get_height()):
		for x in range(image.get_width()):
			var color: Color = image.get_pixel(x, y)
			var brightness: float = color.get_luminance()
			if brightness > _threshold_grayscale:
				image.set_pixel(x, y, Color(1, 1, 1, color.a))
			else:
				image.set_pixel(x, y, Color(0, 0, 0, color.a))
	var texture: Texture2D = ImageTexture.create_from_image(image)

	on_refresh_texture_updated.emit(texture)
	if _texture_rectangle:
		_texture_rectangle.texture = texture

	var packed_bytes: PackedByteArray = PackedByteArray()
	for y in range(image.get_height()):
		var current_byte: int = 0
		for x in range(image.get_width()):
			var color: Color = image.get_pixel(x, y)
			if color.r > 0.5:
				current_byte = current_byte | (1 << (7 - (x % 8)))
			if x % 8 == 7:
				packed_bytes.append(current_byte)
				current_byte = 0
		if image.get_width() % 8 != 0:
			packed_bytes.append(current_byte)
	#print("Packed: ", packed_bytes)

	on_packed_byte_black_and_white_binary.emit(packed_bytes)
