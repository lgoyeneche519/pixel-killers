extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -900.0
const DOUBLE_JUMP_VELOCITY = -700
@onready var timer = $Timer
@export var sprite_2d: AnimatedSprite2D
@export var particle: PackedScene
var jump_sound
var facing_left = false
var jump_count = 0
var is_damaged = false
var damage_timer = 0.0
var ParticleScene = preload("res://Assets/Scenes/particle.tscn")


func _ready():
	jump_sound = get_node("/root/Sounds/JumpSound")
	velocity = Vector2.ZERO
	is_damaged = false
	damage_timer = 0
	jump_count = 0
	facing_left = false
func take_damage():
	is_damaged = true
	damage_timer = 0.3
	sprite_2d.play("Damage")
func jump():
	velocity.y = -600
	spawn_particle()
func jump_side(x):
	velocity.y = -300
	velocity.x = x
func _physics_process(delta: float) -> void:
	var was_on_floor = is_on_floor()
	var just_left_ledge = was_on_floor and not is_on_floor() and velocity.y>=0
	if just_left_ledge:
		timer.start()
	if Input.is_action_just_pressed("jump") and (is_on_floor() or timer.time_left>0.0):
		velocity.y = JUMP_VELOCITY
	if(Input.is_action_just_pressed("save")):
		GameManager.save_game()
	if(Input.is_action_just_pressed("load")):
		GameManager.load_game()
	if is_damaged:
		damage_timer -= delta
		sprite_2d.play("Damage")
	if damage_timer > 0:
		move_and_slide()
		return
	else:
		is_damaged = false
	if is_on_floor():
		jump_count = 0
		if (velocity.x > 1 || velocity.x < -1):
			sprite_2d.animation = "Run"
		else:
			sprite_2d.animation = "Idle"
	else:
		velocity += get_gravity() * delta
		if (jump_count == 2):
			sprite_2d.animation = "DoubleJump"
		elif velocity.y < 0:
			sprite_2d.animation = "Jump"
		if velocity.y > 100: 
			sprite_2d.animation = "Fall"
	if Input.is_action_just_pressed("jump") and jump_count < 2:
		if (jump_count == 0):
			velocity.y = JUMP_VELOCITY
			jump_sound.playing = true
		else:
			velocity.y = DOUBLE_JUMP_VELOCITY
		jump_count += 1
		if(jump_count==2):
			spawn_particle()
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	if velocity.x < 0:
		facing_left = true
	elif velocity.x > 0:
		facing_left = false
	sprite_2d.flip_h = facing_left
func spawn_particle():
	var particle_node = ParticleScene.instantiate()
	particle_node.position = position
	get_parent().add_child(particle_node)
	await get_tree().create_timer(0.3).timeout
	particle_node.queue_free()
