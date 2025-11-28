extends CharacterBody2D

var enemy_sound
var damage_sound
const Speed = 250.0
const Gravity = 980

func _ready():
	velocity = Vector2.ZERO
	set_physics_process(true)
	set_process(true)
	enemy_sound = get_node("/root/Sounds/EnemySound")
	damage_sound = get_node("/root/Sounds/DamageSound")
	velocity.x = Speed
	$AnimatedSprite2D.play("Run")

func _next_to_left_wall():
	return $Left.is_colliding()

func _next_to_right_wall():
	return $Right.is_colliding()

func flip():
	if _next_to_left_wall() or _next_to_right_wall():
		$AnimatedSprite2D.flip_h = velocity.x < 0
		velocity.x *= -1

func _physics_process(delta):
	velocity.y += Gravity
	flip()
	move_and_slide()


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
