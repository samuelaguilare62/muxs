extends Button

func _on_BotonDesbloquear_pressed():
	Global.skin6_desbloqueada = true
	Global.guardar_datos()
	hide()
