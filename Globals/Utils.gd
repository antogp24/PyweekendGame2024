extends Node

const SAVE_PATH = "user://savegame.bin"
const KEYS = ["player_hearts", "player_gold", "player_kills", "current_level"]

func save_game():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	var data = {
		"player_hearts": Game.player_hearts,
		"player_gold": Game.player_gold,
		"player_kills": Game.player_kills,
		"current_level": Game.current_level
	}
	var json_data = JSON.stringify(data)
	file.store_line(json_data)
	file.close()

func load_game():
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if FileAccess.file_exists(SAVE_PATH):
		if not file.eof_reached():
			var current_line = JSON.parse_string(file.get_line())
			var has_all_keys = true
			for key in KEYS:
				if key not in current_line:
					has_all_keys = false
					break
			if current_line and has_all_keys:
				Game.player_hearts = current_line["player_hearts"]
				Game.player_gold = current_line["player_gold"]
				Game.player_kills = current_line["player_kills"]
				Game.current_level = current_line["current_level"]
			else:
				Game._ready()
				save_game()
		else:
			Game._ready()
			save_game()
