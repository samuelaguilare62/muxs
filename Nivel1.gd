extends Button

func _on_Nivel1_pressed():
	print("Botón Nivel 1 presionado")
	var error = get_tree().change_scene("res://Node2D.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
