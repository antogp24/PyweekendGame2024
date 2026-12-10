extends Node2D

func _ready():
	Utils.load_game()

func _on_quit_button_pressed():
	get_tree().quit()

func _on_play_button_pressed():
	Utils.load_game()
	SceneTransition.change_scene("res://Levels/level-%s.tscn" % Game.current_level)
	GlobalSound.play_select_sound()

func _on_new_pressed():
	Game._ready()
	Utils.save_game()
	SceneTransition.change_scene("res://Levels/level-0.tscn")
	GlobalSound.play_select_sound()
