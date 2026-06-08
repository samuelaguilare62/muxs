extends Button

func _on_Empezar_pressed():
	print("Botón Empezar presionado")
	var error = get_tree().change_scene("res://Niveles.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
