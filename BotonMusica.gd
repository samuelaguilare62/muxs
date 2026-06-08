extends Button

func _ready():
	MusicPlayer.desactivar_musica()
	actualizar_estado()

func _pressed():
	if MusicPlayer.player.stream_paused:
		MusicPlayer.activar_musica()
	else:
		MusicPlayer.desactivar_musica()

	actualizar_estado()

func actualizar_estado():
	text = MusicPlayer.obtener_estado()
