extends Node2D

var original_position: Vector2

func _ready():
	$Label.modulate.a = 0
	$Label.position.y = -20
	original_position = $Label.position


enum {FADE_IN, FADE_OUT}
func fade(type := FADE_IN, duration := 0.3):
	var tween0 = $Label.create_tween()
	var tween1 = $Label.create_tween()
	
	var offset: Vector2
	var alpha: float
	match type:
		FADE_IN:
			offset = -Vector2(0,10)
			alpha = 1
		FADE_OUT:
			offset = Vector2(0,10)
			alpha = 0
	
	tween0.tween_property($Label, "position", original_position + offset, duration)
	tween1.tween_property($Label, "modulate:a", alpha, duration)
	await tween0.finished


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		fade(FADE_IN)


func _on_area_2d_body_exited(body):
	if body.name == "Player":
		fade(FADE_OUT)
