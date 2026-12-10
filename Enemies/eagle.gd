extends CharacterBody2D

var chasing_player: bool
var alive: bool

const SPEED = 3500
const KNOCKBACK = Vector2(200, 200)

func _ready():
	alive = true
	chasing_player = false
	$AnimatedSprite2D.play("Attack")

func _physics_process(delta):
	if not alive:
		return
	if chasing_player:
		var direction = (Game.player.position - self.position).normalized()
		velocity.x = direction.x * SPEED * delta
		velocity.y = direction.y * SPEED * delta
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = true
		elif velocity.x < 0:
			$AnimatedSprite2D.flip_h = false
	else:
		velocity = Vector2.ZERO
	move_and_slide()


func _on_player_detection_body_entered(body):
	if body.name == "Player":
		chasing_player = true


func _on_player_detection_body_exited(body):
	if body.name == "Player":
		chasing_player = false


func _on_death_body_entered(body):
	if body.name == "Player":
		kill_self()


func kill_self():
	if alive:
		$DeathSound.play()
		Game.player.velocity.y = Game.player.JUMP_VELOCITY * 0.8
		Game.player_kills += 1
	alive = false
	$AnimatedSprite2D.play("Death")
	$CollisionShape2D.set_deferred("disabled", true)
	await $AnimatedSprite2D.animation_finished
	self.queue_free()


func _on_player_damage_body_entered(body):
	if body.name == "Player" and alive:
		Game.camera.shake(0.3, 1.5)
		
		var direction = (Game.player.position - self.position).normalized()
		Game.player.play_hurt_sound()
		Game.player.start_damage_timer()
		Game.player.just_got_damaged = true
		
		Game.player_hearts -= 1
		Game.player.velocity.x = direction.x * KNOCKBACK.x
		Game.player.velocity.y = direction.y * KNOCKBACK.y
		Game.player.move_and_slide()
