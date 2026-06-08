extends Node

onready var player = $AudioStreamPlayer

var canciones = []
var ultima_cancion = ""
var cancion_actual = ""

var carpetas = [
	"/storage/emulated/0/Music",
	"/storage/emulated/0/Download",
	"/storage/emulated/0/Downloads",
	"/storage/emulated/0/DCIM"
]

func _ready():
	randomize()
	player.connect("finished", self, "_cuando_termina")
	
	# Don't load songs automatically on Android to prevent crash
	if OS.get_name() != "Android":
		cargar_canciones()

func cargar_canciones():

	print("Buscando canciones...")

	canciones.clear()

	for carpeta in carpetas:

		buscar_musica(carpeta)

	print("Canciones encontradas: ", canciones.size())

	# Cargar primera cancion pero pausada
	if canciones.size() > 0:

		reproducir_aleatoria()

		player.stream_paused = true

func buscar_musica(ruta):

	var dir = Directory.new()

	if dir.open(ruta) != OK:
		return

	dir.list_dir_begin(true, true)

	var archivo = dir.get_next()

	while archivo != "":

		var ruta_completa = ruta + "/" + archivo

		# Buscar dentro de carpetas
		if dir.current_is_dir():

			buscar_musica(ruta_completa)

		# Detectar mp3
		elif archivo.to_lower().ends_with(".mp3"):

			canciones.append(ruta_completa)

		archivo = dir.get_next()

	dir.list_dir_end()

func reproducir_aleatoria():

	if canciones.size() == 0:
		return

	var ruta = canciones[randi() % canciones.size()]

	# Evitar repetir
	while ruta == ultima_cancion and canciones.size() > 1:

		ruta = canciones[randi() % canciones.size()]

	ultima_cancion = ruta

	cancion_actual = ruta.get_file()

	var file = File.new()

	if not file.file_exists(ruta):
		return

	file.open(ruta, File.READ)

	var mp3 = AudioStreamMP3.new()

	mp3.data = file.get_buffer(file.get_len())

	file.close()

	player.stream = mp3
	player.play()

	print("Reproduciendo: ", cancion_actual)

func activar_musica():
	if canciones.size() == 0:
		if OS.get_name() == "Android":
			var _permisos = OS.request_permissions()
		cargar_canciones()

	if canciones.size() == 0:
		return

	player.stream_paused = false

func desactivar_musica():

	player.stream_paused = true

func musica_activada():

	return !player.stream_paused

func obtener_estado():

	if player.stream_paused:
		return "🎵 OFF"

	return "🎵 ON"

func _cuando_termina():

	reproducir_aleatoria()

func _notification(what):

	# Minimizar juego
	if what == MainLoop.NOTIFICATION_WM_FOCUS_OUT:

		player.stream_paused = true

	# Volver al juego
	if what == MainLoop.NOTIFICATION_WM_FOCUS_IN:

		pass
