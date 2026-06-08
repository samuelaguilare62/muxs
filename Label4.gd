extends Label

func _process(_delta):
	var porcentaje = int(((Global.volumen_juego + 50.0) / 50.0) * 100.0)

	if porcentaje < 0:
		porcentaje = 0
	elif porcentaje > 100:
		porcentaje = 100

	text = str(porcentaje) + "%"
