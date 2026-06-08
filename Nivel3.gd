extends Button

func _on_Nivel3_pressed():
	print("Botón Nivel 3 presionado")
	var error = get_tree().change_scene("res://Nivel3.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
