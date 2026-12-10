extends Area2D


func _on_body_entered(body):
	if body.name == "Player":
		Game.player_gold += 1
		$PickedUpSound.play()
		var tween0 = get_tree().create_tween()
		var tween1 = get_tree().create_tween()
		tween0.tween_property(self, "position", position - Vector2(0,25), 0.3)
		tween1.tween_property(self, "modulate:a", 0, 0.3)
		tween0.tween_callback(queue_free)
