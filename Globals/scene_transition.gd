extends CanvasLayer

enum {
	DISSOLVE,
	PIXELATE,
}

func change_scene(target: String, transition := DISSOLVE):
	match transition:
		DISSOLVE:
			transition_dissolve(target)
		PIXELATE:
			transition_pixelate(target)

func transition_dissolve(target: String):
	$AnimationPlayer.play("dissolve")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file(target)
	$AnimationPlayer.play_backwards("dissolve")

func screenshot_pixelate():
	var image = get_viewport().get_texture().get_image()
	var texture = ImageTexture.create_from_image(image)
	$PixelationRect.texture = texture

func transition_pixelate(target: String):
	screenshot_pixelate()
	$AnimationPlayer.play("pixelation")
	await $AnimationPlayer.animation_finished
	$PixelationRect.texture = null
	get_tree().change_scene_to_file(target)
	await get_tree().process_frame
	screenshot_pixelate()
	$AnimationPlayer.play_backwards("pixelation")
	await $AnimationPlayer.animation_finished
	$PixelationRect.texture = null
