extends Node

func play_select_sound():
	$SelectSound.play()

func play_teleport_sound():
	$TeleportSound.play()

func play_background_music():
	if not $BackgroundMusic.playing:
		$BackgroundMusic.play()

func stop_background_music():
	$BackgroundMusic.stop()

func play_heal_sound():
	$HealSound.play()
