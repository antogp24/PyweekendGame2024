extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -380.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity") * 0.8

var wall_sliding = false
var wall_slide_timer = 0.0
var wall_jumps = 1

var can_jump = false
var coyote_time = 0.2

var just_got_damaged = false

func _ready():
	$AnimationPlayer.play("Idle")
	Game.player = self


func _physics_process(delta):
	if Game.player_hearts <= 0:
		get_tree().change_scene_to_file("res://GameOver/game_over.tscn")
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if is_on_floor() and can_jump == false:
		can_jump = true
	elif can_jump and $CoyoteTimer.is_stopped():
		$CoyoteTimer.start(coyote_time)
	var pressed_jump = Input.is_action_just_pressed("ui_accept")
	if pressed_jump and can_jump:
		$JumpSound.play()
		velocity.y = JUMP_VELOCITY

	if velocity.y < 0 and not just_got_damaged:
		$AnimationPlayer.play("Jump")
	elif velocity.y > 0 and not just_got_damaged:
		$AnimationPlayer.play("Fall")
	
	# Get the input direction and handle the movement/deceleration.
	var direction = Input.get_axis("ui_left", "ui_right")
	if $"../HUD/Left".is_pressed():
		direction = -1
	elif $"../HUD/Right".is_pressed():
		direction = 1
	
	# Flipping the sprite depending on the direction
	if direction == 1:
		$AnimatedSprite2D.flip_h = false
		$WallJumpRect/CollisionShape2D.position.x = 6
	elif direction == -1:
		$AnimatedSprite2D.flip_h = true
		$WallJumpRect/CollisionShape2D.position.x = -6
	
	# Moving and animating the player
	if direction:
		velocity.x = direction * SPEED
		if velocity.y == 0 and not just_got_damaged:
			$AnimationPlayer.play("Run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor() and not just_got_damaged:
			$AnimationPlayer.play("Idle")
	
	if just_got_damaged:
		$AnimationPlayer.play("Damage")
	
	# Handling wall sliding
	if is_on_floor():
		wall_sliding = false
		wall_slide_timer = 0
	if wall_sliding and wall_slide_timer < 8 and wall_jumps >= 1 and velocity.y > 0:
		wall_slide_timer += 0.1
		velocity.y *= 0.7
		if pressed_jump or $"../HUD/Up".is_pressed():
			$JumpSound.play()
			wall_jumps -= 1
			velocity.y = JUMP_VELOCITY * 0.8
			$AnimatedSprite2D.flip_h = not $AnimatedSprite2D.flip_h
	
	move_and_slide()


func _on_wall_jump_rect_body_entered(body):
	if body.is_in_group("tiles") and not is_on_floor():
		wall_sliding = true
		wall_slide_timer = 0
		wall_jumps = 1


func _on_wall_jump_rect_body_exited(body):
	if body.is_in_group("tiles"):
		wall_sliding = false
		wall_slide_timer = 0
		wall_jumps = 1


func _on_coyote_timer_timeout():
	can_jump = false


func _on_damage_timer_timeout():
	just_got_damaged = false


func play_hurt_sound():
	$HurtSound.play()


func start_damage_timer():
	$DamageTimer.start()
