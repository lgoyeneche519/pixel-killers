extends RigidBody2D

var damage_sound

func _ready():
	damage_sound = get_node("/root/Sounds/DamageSound")

func _on_area_2d_body_entered(body):
	if body.is_in_group("players"):
		var y_delta = position.y - body.position.y
		var x_delta = body.position.x - position.x
		body.take_damage()
		damage_sound.playing = true
		GameManager.points = 0
		if x_delta > 0:
			body.jump_side(200)
		else:
			body.jump_side(-200)
		# reiniciar después de 0.8 segundos usando Timer
		var timer = Timer.new()
		timer.wait_time = 0.8
		timer.one_shot = true
		timer.connect("timeout", Callable(self, "_reload_level"))
		add_child(timer)
		timer.start()

func _reload_level():
	get_tree().reload_current_scene()
