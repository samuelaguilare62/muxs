extends Control

func _ready():
	$Notificacion.hide()

# -------------------------------------------------
# 🟢 SELECCIÓN DE SKINS
# -------------------------------------------------

func seleccionar_skin(id, nombre, textura):
	Global.skin_actual = id
	Global.guardar_datos()

	mostrar_notificacion(nombre, load(textura))


func _on_Button_pressed():
	seleccionar_skin(0, "MUXS", "res://skins/skin.svg")
	cambiar_escena()

func _on_Button2_pressed():
	seleccionar_skin(1, "SOMBRIO", "res://skins/skin2.svg")
	cambiar_escena()

func _on_Button3_pressed():
	seleccionar_skin(2, "MINIOS", "res://skins/skin3.svg")
	cambiar_escena()

func _on_Button4_pressed():
	seleccionar_skin(3, "FULGOR", "res://skins/skin4.svg")
	cambiar_escena()

func _on_Button5_pressed():
	seleccionar_skin(4, "ZUNOX", "res://skins/skin5.svg")
	cambiar_escena()

func _on_Button6_pressed():
	seleccionar_skin(5, "ZOMBIE", "res://skins/skin6.svg")
	cambiar_escena()

# -------------------------------------------------
# 📢 NOTIFICACIÓN (SIN BLOQUEAR)
# -------------------------------------------------

func mostrar_notificacion(nombre, textura):
	$Notificacion/Label.text = "Skin equipada: " + nombre
	$Notificacion/TextureRect.texture = textura
	$Notificacion/Label.add_color_override("font_color", Color(1, 0.84, 0))
	$Notificacion.show()

	yield(get_tree().create_timer(2.0), "timeout")
	$Notificacion.hide()

# -------------------------------------------------
# 🔄 CAMBIO DE ESCENA SEGURO
# -------------------------------------------------

func cambiar_escena():
	yield(get_tree().create_timer(0.2), "timeout")
	if Global.nivel_actual != null and Global.nivel_actual != "":
		get_tree().change_scene(Global.nivel_actual)
	else:
		get_tree().change_scene("res://Node2D.tscn")
