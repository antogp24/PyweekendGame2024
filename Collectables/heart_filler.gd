extends Node2D


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		Game.player_hearts = Game.MAX_PLAYER_HEARTS
		GlobalSound.play_heal_sound()
		queue_free()
