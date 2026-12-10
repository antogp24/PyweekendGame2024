extends CharacterBody2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity") * 0.3
var chasing_player: bool
var alive: bool

const SPEED = 1500
const KNOCKBACK = Vector2(1000, 200)

func _ready():
	alive = true
	chasing_player = false
	$AnimatedSprite2D.play("Idle")

func _physics_process(delta):
	if not alive:
		return
	if not is_on_floor():
		velocity.y += gravity * delta
	if chasing_player:
		$AnimatedSprite2D.play("Jump")
		var direction = (Game.player.position - self.position).normalized()
		velocity.x = direction.x * SPEED * delta
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = true
		elif velocity.x < 0:
			$AnimatedSprite2D.flip_h = false
	else:
		velocity.x = 0
		$AnimatedSprite2D.play("Idle")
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
		if self.velocity.y > 0:
			kill_self()
			return
		
		Game.player.play_hurt_sound()
		Game.player.start_damage_timer()
		Game.player.just_got_damaged = true
		
		Game.player_hearts -= 1
		Game.player.velocity.x = direction.x * KNOCKBACK.x
		Game.player.velocity.y = -KNOCKBACK.y
		Game.player.move_and_slide()
