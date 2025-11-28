extends Area2D

var damage_sound

func _ready():
	damage_sound = get_node("/root/Sounds/DamageSound")

func _on_body_entered(body: Node2D) -> void:
		if body.is_in_group("players"):
			damage_sound.playing=true
			await get_tree().create_timer(0.8).timeout
			get_tree().reload_current_scene()
			GameManager.points = 0
