extends Button

func _on_menu_pressed():
	get_tree().paused = false
	var error = get_tree().change_scene("res://MainMenu.tscn")
	if error != OK:
		print("Failed to change scene: ", error)
