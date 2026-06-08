extends Node

var skin_actual = 0
var skin6_desbloqueada = false
var nivel_actual = "res://Node2D.tscn"
var sensibilidad = 1.0

# Música del juego
var musica_juego_activa = true
var volumen_juego = 0.0

# Música local
var musica_local_activa = false
var volumen_musica = 0.0

const SAVE_PATH = "user://datos.save"

func _ready():
	cargar_datos()
	print(ProjectSettings.globalize_path(SAVE_PATH))
	

func guardar_datos():

	var archivo = File.new()

	var err = archivo.open(SAVE_PATH, File.WRITE)

	print("Guardar datos, resultado:", err)

	if err == OK:

		var datos = {
			"skin_actual": skin_actual,
			"sensibilidad": sensibilidad,
			"musica_juego_activa": musica_juego_activa,
			"volumen_juego": volumen_juego,
			"musica_local_activa": musica_local_activa,
			"volumen_musica": volumen_musica,
			"skin6_desbloqueada": skin6_desbloqueada,
		}

		archivo.store_var(datos)
		archivo.close()

		print("Datos guardados")
		print(ProjectSettings.globalize_path(SAVE_PATH))
		
func cargar_datos():

	var archivo = File.new()

	if archivo.file_exists(SAVE_PATH):

		if archivo.open(SAVE_PATH, File.READ) == OK:

			var datos = archivo.get_var()

			if typeof(datos) == TYPE_DICTIONARY:

				skin_actual = datos.get("skin_actual", 0)
				skin6_desbloqueada = datos.get("skin6_desbloqueada", false)
				sensibilidad = datos.get("sensibilidad", 1.0)

				musica_juego_activa = datos.get("musica_juego_activa", true)
				volumen_juego = datos.get("volumen_juego", 0.0)

				musica_local_activa = datos.get("musica_local_activa", false)
				volumen_musica = datos.get("volumen_musica", 0.0)

			archivo.close()
