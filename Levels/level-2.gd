extends Node2D


func _ready():
	Game.current_level = 2
	Game.player_hearts = Game.MAX_PLAYER_HEARTS
	GlobalSound.play_background_music()
