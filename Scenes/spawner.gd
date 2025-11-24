extends Node2D

@onready var cherry = load("res://Scenes/collectible.tscn")
var timer
var cherry_present = false 

func _ready():
	timer = get_node("Timer")
	timer.stop()
	timer.wait_time = randf_range(2,3)
	timer.start()
	
func spawn():
	if not cherry_present:
		var inst = cherry.instantiate()
		add_child(inst)
		cherry_present = true
		if inst.has_signal("collected"):
			inst.collected.connect(on_cherry_collected) 

func on_cherry_collected():
	cherry_present = false
	timer.wait_time = randf_range(2,3)
	timer.start()

func _on_timer_timeout():
	spawn()
