extends CharacterBody2D


const Speed = 150
const Gravity = 590
const JumpPower = -300
var nJumps = 1
var facing_wall = true

func nearPlayer() -> bool:
	return $Near.is_colliding() or $NearL.is_colliding()

func seePlayer() -> bool:
	return $Right.is_colliding() or $Left.is_colliding()

func move():
	velocity.x = Speed if facing_wall else -Speed
	$AnimatedSprite2D.flip_h = not facing_wall
	$AnimatedSprite2D.play("Run")

func stop():
	velocity.x = 0
	$AnimatedSprite2D.play("Idle")

func flip_direction():
	facing_wall = !facing_wall
	$AnimatedSprite2D.flip_h = not facing_wall

func jump():
	if nJumps > 0:
		velocity.y = JumpPower
		nJumps -= 1
		$AnimatedSprite2D.play("Jump")

func _ready():
	velocity.x = 0
	$AnimatedSprite2D.play("Idle")

func _physics_process(delta):
	velocity.y += Gravity * delta
	if is_on_floor():
		nJumps = 1
		if velocity.x == 0:
			$AnimatedSprite2D.play("Idle")
	var is_seeing_player = seePlayer()
	var is_near_player = nearPlayer()
	if is_seeing_player:
		var player_is_right = $Right.is_colliding()
		var player_is_left = $Left.is_colliding()
		if (player_is_right and not facing_wall) or (player_is_left and facing_wall):
			flip_direction()
		move()
		if is_near_player and is_on_floor():
			jump()
	else:
		stop()
	move_and_slide()
