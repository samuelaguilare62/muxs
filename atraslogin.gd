extends TextureButton

func _on_atraslogin_pressed():
	# Opción 1: Usar change_scene (pero se recomienda la opción 2)
	var error = get_tree().change_scene("res://Niveles.tscn")
	if error != OK:
		print("Error cambiando de escena: ", error)
