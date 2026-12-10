extends CharacterBody2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity") * 0.5
var direction: int
var cancel_floor_detection: bool
var alive: bool

@onready var initial_wall_detection_x = $WallDetection/CollisionShape2D.position.x
@onready var initial_floor_detection_x = $FloorDetection/CollisionShape2D.position.x
const SPEED = 3800
const KNOCKBACK = Vector2(1000, 200)


func _ready():
	alive = true
	direction = -1
	cancel_floor_detection = false


func _physics_process(delta):
	if not alive:
		return
	if not is_on_floor():
		velocity.y += gravity * delta

	velocity.x = direction * SPEED * delta
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = true
		$WallDetection/CollisionShape2D.position.x = -initial_wall_detection_x
		$FloorDetection/CollisionShape2D.position.x = -initial_wall_detection_x
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
		$WallDetection/CollisionShape2D.position.x = initial_wall_detection_x
		$FloorDetection/CollisionShape2D.position.x = initial_wall_detection_x
	
	move_and_slide()


func _on_wall_detection_body_entered(body):
	var floor_detection_body_names = []
	for x in $FloorDetection.get_overlapping_bodies():
		floor_detection_body_names.append(x.name)
	
	if "TileMap" in floor_detection_body_names and body.name != "Player":
		cancel_floor_detection = true
	
	if body.name == "TileMap" or body.name.begins_with("Opossum"):
		direction *= -1


func _on_floor_detection_body_exited(body):
	if cancel_floor_detection:
		cancel_floor_detection = false
	elif body.name == "TileMap":
		direction *= -1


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
		
		var v_direction = (Game.player.position - self.position).normalized()
		if self.velocity.y > 0:
			kill_self()
			return
		
		Game.player.play_hurt_sound()
		Game.player.start_damage_timer()
		Game.player.just_got_damaged = true
		
		Game.player_hearts -= 1
		Game.player.velocity.x = v_direction.x * KNOCKBACK.x
		Game.player.velocity.y = -KNOCKBACK.y
		Game.player.move_and_slide()

