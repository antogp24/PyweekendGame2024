extends CanvasLayer
var one_heart_size: float

func _ready():
	one_heart_size = $FullHearts.size.x
	$FullHearts.size.x = one_heart_size * Game.MAX_PLAYER_HEARTS
	$EmptyHearts.size.x = one_heart_size * Game.MAX_PLAYER_HEARTS

func _process(_delta):
	$FullHearts.size.x = Game.player_hearts * one_heart_size
	$"Kills/Text".text = str(Game.player_kills)
	$"Cherries/Text".text = str(Game.player_gold)


func _on_up_pressed():
	var player = $"../Player"
	if player.can_jump:
		$"../Player/JumpSound".play()
		player.velocity.y = player.JUMP_VELOCITY
