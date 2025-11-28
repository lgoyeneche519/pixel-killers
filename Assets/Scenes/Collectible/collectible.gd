extends Area2D

var coin_sound

func _ready():
	coin_sound = get_node("/root/Sounds/CoinSound")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("players"):
		GameManager.add_points()
		coin_sound.playing = true
		queue_free()
