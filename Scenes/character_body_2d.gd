extends CharacterBody2D

var jump_sound
const SPEED = 160.0
const JUMP_VELOCITY = -480.0
@onready var sprite_2d = $Sprite2D
@onready var timer = $Timer
@onready var cam = $Camera2D
@onready var cam_timer: Timer = $CamTimer
@onready var jump_label: Label = %JumpLabel


var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	jump_label = get_node("/root/Ui/Sprite2D/JumpLabel")
	jump_label.text = str(int(jump_label.text) == 0)
	jump_sound = get_node("/root/Sounds/JumpSound")

func _physics_process(delta): 
	if(velocity.x>1 ||velocity.x<-1): 
		sprite_2d.animation="Run" 
	else: 
		sprite_2d.animation="Idle" 
	 
	if not is_on_floor(): 
		velocity.y += gravity * delta 
		sprite_2d.animation="Jump" 

	if Input.is_action_just_pressed("jump") and (is_on_floor() or timer.time_left>0.0): 
		velocity.y = JUMP_VELOCITY
		jump_label.text = str(int(jump_label.text)+1)
		jump_sound.playing = true
 
	var direction = Input.get_axis("left", "right") 
	if direction:
		velocity.x = direction * SPEED 
	else: 
		velocity.x = move_toward(velocity.x, 0, 10) 
	var was_on_floor = is_on_floor()
	move_and_slide() 
	var just_left_ledge = was_on_floor and not is_on_floor() and velocity.y>=0
	if just_left_ledge:
		timer.start()
	var isLeft =velocity.x<0 
	sprite_2d.flip_h=isLeft 
	move_and_slide()
	if Input.is_action_just_pressed("zoomIn"):
		if(cam.zoom<=Vector2(2,2)):
			cam.zoom = cam.zoom+Vector2(.5,.5)
	if Input.is_action_just_pressed("zoomOut"):
		if(cam.zoom>=Vector2(.5,.5)):
			cam.zoom = cam.zoom-Vector2(.5,.5)
	if Input.is_action_just_pressed("Recorrido"):
		CameraMove()

var accum = 0 
var itera = 0 
var conta = 0 
var maxim = 26 
var steps = 40 

func CameraMove(): 
	itera = 0 
	conta = 0 
	accum = 0 
	cam_timer.start() 
	cam.drag_horizontal_enabled = false

func _on_cam_timer_timeout():
	if itera <= maxim:
		accum -= 20
		cam.offset = Vector2(accum, 0)
		itera += 1
	elif itera > maxim:
		if cam.offset.x < 0:
			accum += 20
			cam.offset = Vector2(accum, 0)
			conta += 1
			if conta == maxim:
				cam_timer.stop()
				cam.drag_horizontal_enabled = true
				cam.offset = Vector2(0, 0)
