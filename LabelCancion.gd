extends Label

var estado_anterior = false
var cancion_anterior = ""

func _ready():
	actualizar_texto()

func _process(_delta):
	var esta_pausado = MusicPlayer.player.stream_paused

	# Actualizar solo si cambió el estado o la canción
	if esta_pausado != estado_anterior or MusicPlayer.cancion_actual != cancion_anterior:
		actualizar_texto()
		estado_anterior = esta_pausado
		cancion_anterior = MusicPlayer.cancion_actual

func actualizar_texto():
	if MusicPlayer.player.stream_paused:
		text = "Musica apagada"
	else:
		text = "Reproduciendo música del juego"
