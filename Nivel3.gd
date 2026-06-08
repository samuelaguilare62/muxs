extends Button


func _on_Nivel3_pressed():
	get_tree().paused = false
	var error = get_tree().change_scene("res://Nivel3.tscn")
	if error != OK:
		print("Error changing scene: ", error)

