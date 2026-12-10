extends Node2D

const KNOCKBACK = Vector2(650, -250)

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		Game.player.play_hurt_sound()
		Game.player.start_damage_timer()
		Game.player.just_got_damaged = true
		
		var rot = int(rad_to_deg(self.rotation))
		Game.player_hearts -= 0.5
		Game.player.velocity.y = KNOCKBACK.y
		if rot == 90:
			Game.player.velocity.x = KNOCKBACK.x
		elif rot == -90:
			Game.player.velocity.x = -KNOCKBACK.x
		Game.player.move_and_slide()
