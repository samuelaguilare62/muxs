extends Button

func _on_Nivel2_pressed():
	print("Botón Nivel 2 presionado")
	var error = get_tree().change_scene("res://Nivel2.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
