extends Node2D

func _ready():
	$RedRect.color = Color(1, 0, 0, 1)
	Game.player_hearts = Game.MAX_PLAYER_HEARTS
	Utils.save_game()
	$DeathSound.play()
	GlobalSound.stop_background_music()

func _process(_delta):
	var color_tween = $RedRect.create_tween()
	color_tween.tween_property($RedRect, "modulate:a", 0, 2)

func _on_tite_screen_pressed():
	SceneTransition.change_scene("res://main.tscn")
	GlobalSound.play_select_sound()

func _on_retry_pressed():
	SceneTransition.change_scene("res://Levels/level-%s.tscn" % Game.current_level)
	GlobalSound.play_select_sound()
