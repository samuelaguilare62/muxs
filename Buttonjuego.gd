extends Button

func _ready():
	actualizar_estado()

func _pressed():

	if Global.musica_juego_activa:
		GameMusic.desactivar_musica()
	else:
		GameMusic.activar_musica()

	actualizar_estado()

func actualizar_estado():

	text = GameMusic.obtener_estado()
