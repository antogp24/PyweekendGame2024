extends Node2D


func _ready():
	Game.current_level = 5
	Game.player_hearts = Game.MAX_PLAYER_HEARTS
	GlobalSound.play_background_music()
