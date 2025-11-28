extends Node
@onready var pause_panel: Panel = %PausePanel

func _process(delta):
	var esc_pressed = Input.is_action_just_pressed("pause")
	if (esc_pressed == true):
		get_tree().paused = true
		pause_panel.show()


func _on_resume_pressed():
	pause_panel.hide()
	get_tree().paused = false


func _on_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Assets/Scenes/Levels/menu.tscn")


func _on_b_pause_pressed() -> void:
	pause_panel.show()


func _on_b_restart_pressed() -> void:
	get_tree().call_deferred("reload_current_scene")
