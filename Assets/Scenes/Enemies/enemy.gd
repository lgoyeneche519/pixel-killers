extends RigidBody2D

var enemy_sound
var damage_sound

func _ready():
	enemy_sound = get_node("/root/Sounds/EnemySound")
	damage_sound = get_node("/root/Sounds/DamageSound")
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("players"):
		var y_delta = position.y - body.position.y
		var x_delta = body.position.x - position.x
		print(y_delta)
		if(y_delta > 100 || y_delta < -396):
			print("Enemy destroyed")
			enemy_sound.playing=true
			queue_free()
			body.jump()
		else:
			print("Player destroyed")
			body.take_damage()
			if (x_delta > 0):
				body.jump_side(200)
			else:
				body.jump_side(-200)
			damage_sound.playing=true
			await get_tree().create_timer(0.8).timeout
			GameManager.decrease_health()
