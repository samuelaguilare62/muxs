extends Node2D

onready var player = $AudioStreamPlayer

func _ready():

	player.stream = preload("res://muxs_music.mp3")

	player.volume_db = Global.volumen_juego + 6
	player.stream_paused = !Global.musica_juego_activa

	player.play()


func activar_musica():
	print("ACTIVAR")
	Global.musica_juego_activa = true
	player.stream_paused = false
	Global.guardar_datos()

func desactivar_musica():
	print("DESACTIVAR")
	Global.musica_juego_activa = false
	player.stream_paused = true
	Global.guardar_datos()

func _process(_delta):
	if Input.is_action_just_pressed("ui_accept"):
		print("Activa:", Global.musica_juego_activa)
		print("Pausada:", player.stream_paused)
		print("Playing:", player.playing)
		print("Volumen:", player.volume_db)

func obtener_estado():

	if player.stream_paused:
		return "🎮 OFF"

	return "🎮 ON"


func subir_volumen():

	Global.volumen_juego += 2.0

	if Global.volumen_juego > 0:
		Global.volumen_juego = 0

	player.volume_db = Global.volumen_juego + 6

	Global.guardar_datos()


func bajar_volumen():

	Global.volumen_juego -= 2.0

	if Global.volumen_juego < -80:
		Global.volumen_juego = -80

	player.volume_db = Global.volumen_juego + 6

	Global.guardar_datos()


func obtener_volumen():

	return int(((Global.volumen_juego + 80.0) / 80.0) * 100.0)
