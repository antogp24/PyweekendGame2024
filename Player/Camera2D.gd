extends Camera2D

var shake_amount = 0.0
var default_offset: Vector2 = offset
var tween: Tween


func _ready():
	set_process(true)
	Game.camera = self
	tween = create_tween()
	randomize()


func _process(_delta):
	if shake_amount != 0:
		offset = Vector2(randf_range(-1, 1) * shake_amount, randf_range(-1, 1) * shake_amount)


func shake(time: float, amount: float):
	$ScreenShakeTimer.wait_time = time
	shake_amount = amount
	set_process(true)
	$ScreenShakeTimer.start()


func _on_screen_shake_timer_timeout():
	set_process(false)
	Tween.interpolate_value(self, "offset", 1, 1, tween.TRANS_LINEAR, tween.EASE_IN)
