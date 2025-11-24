extends Node
var points_label
var texture_progress_bar
var puntos = 0

func _ready():
	points_label = get_node("/root/Ui/Panel/PointsLabel")
	texture_progress_bar = get_node("/root/Ui/TextureRect/TextureProgressBar")
	

func add_puntos():
	puntos += 1
	points_label.text = str(puntos)
	texture_progress_bar.value += 1

func reset():
	puntos=0
	texture_progress_bar.value = 0
	points_label.text = str(puntos)
