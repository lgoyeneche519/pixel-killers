extends Node

var points_label: Label = null
var points: int = 0
var lives = 3
var save_path="user://same_game.dat"
@export var hearts : Array[Node]
var game_data : Dictionary={
	"points": points,
	"lives": lives
}

func _ready():
	GameManager.reset_all()
func save_game()->void:
	game_data["points"] = points
	game_data["lives"] = lives
	var save_file = FileAccess.open(save_path,FileAccess.WRITE)
	save_file.store_var(game_data)
	save_file=null
	print("Game saved")
func load_game()->void:
	if(FileAccess.file_exists(save_path)):
		var save_file = FileAccess.open(save_path,FileAccess.READ)
		game_data = save_file.get_var()
		save_file = null
		points = game_data["points"]
		lives = game_data["lives"]
		print("Game loaded")
		print(game_data)
func decrease_health():
	lives -= 1
	print(lives)
	for h in hearts.size():
		if(h<lives):
			hearts[h].show()
		else:
			hearts[h].hide()
	if(lives==0):
		get_tree().reload_current_scene()
		reset_all()

func register_points_label(label_node: Label):
	points_label = label_node
	update_points_display()
func update_points_display():
	if points_label and is_instance_valid(points_label):
		points_label.text = "Points: " + str(points)
func add_points():
	points += 1
	print("points: ", points)
	update_points_display()
func reset_all():
	lives = 3
	points = 0
