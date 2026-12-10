extends Node2D

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		var next_level: String = "res://Levels/level-%s.tscn" % (Game.current_level + 1)
		SceneTransition.change_scene(next_level, SceneTransition.PIXELATE)
		Game.player_hearts = Game.MAX_PLAYER_HEARTS
		GlobalSound.play_teleport_sound()
