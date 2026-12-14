
## Send requests from the player to the game through the singleton bridge.
class_name LabTvTbioSenderPlayerToGameGate


func send_byte_to_game_from_the_player(byte_array : PackedByteArray):
	LabTvTbioOutsidePlayerToGameInstance._instance_in_scene.send_byte_to_game_from_the_player(byte_array)
	

func send_text_to_game_from_the_player(text : String):
	LabTvTbioOutsidePlayerToGameInstance._instance_in_scene.send_text_to_game_from_the_player(text)
