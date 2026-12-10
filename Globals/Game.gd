extends Node

const MAX_PLAYER_HEARTS = 5.0 
var player_hearts: float
var player_gold: int
var player_kills: int
var current_level: int

var camera: Camera2D
var player: CharacterBody2D

func _ready():
	player_hearts = MAX_PLAYER_HEARTS
	player_gold = 0
	player_kills = 0
	current_level = 0 

func _notification(what):
	if what in [NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_WM_GO_BACK_REQUEST]:
		if get_tree().current_scene.name == "main":
			return
		Utils.save_game()
