extends Button

func _on_config_pressed():
	print("Botón Configuración presionado")
	var error = get_tree().change_scene("res://conf.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
