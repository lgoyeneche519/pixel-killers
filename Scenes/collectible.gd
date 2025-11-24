extends Area2D

signal collected

var coin_sound

func _ready():
	coin_sound = get_node("/root/Sounds/CoinSound")

func _on_body_entered(body: Node2D):
	if (body.name == "CharacterBody2D"):
		collected.emit()
		SingleGameManager.add_puntos()
		coin_sound.playing = true
		queue_free()
