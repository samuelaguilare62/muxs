extends KinematicBody2D

var velocidad = Vector2()

onready var texto = get_node("../iu/ReiniciarTexto")
onready var sprite = $Sprite
onready var Player = $Player

const RAPIDEZ = 200
const GRAVEDAD = 1900
const SALTO = -300

var muerto = false

# Doble salto
var puede_doble_salto = true
var doble_salto_usado = false


var skins = [
	preload("res://skins/untitled.svg"),
	preload("res://skins/skin2.svg"),
	preload("res://skins/skin3.svg")
]

func _ready():

	sprite.texture = skins[Global.skin_actual]

	sprite.scale = Vector2(-0.926, 1)


func _physics_process(delta):

	# Reiniciar nivel si murió
	if muerto:

		if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(BUTTON_LEFT):

			var _resultado = get_tree().reload_current_scene()

		return


	# Gravedad
	velocidad.y += GRAVEDAD * delta


	# Movimiento horizontal
	velocidad.x = 0


	if Input.is_action_pressed("ui_right"):
		velocidad.x = RAPIDEZ
		
	if  Input.is_action_pressed("ui_left"):
		velocidad.x = -RAPIDEZ
		

#	if Input.is_action_pressed("ui_right"):
#		velocidad.x = RAPIDEZ
#		Player.scale.x = 1
#
#	elif Input.is_action_pressed("ui_left"):
#		velocidad.x = -RAPIDEZ
#		Player.scale.x = -1

		
	# Reiniciar doble salto
	if is_on_floor():
		doble_salto_usado = false


	# Saltos
	if Input.is_action_just_pressed("ui_accept"):

		# Salto normal
		if is_on_floor():

			velocidad.y = SALTO

		# Doble salto
		elif puede_doble_salto and not doble_salto_usado:

			velocidad.y = SALTO

			doble_salto_usado = true


	# Movimiento
	velocidad = move_and_slide(velocidad, Vector2.UP)


	# Morir al caer
	if position.y > 1000:
		morir()


func morir():

	muerto = true

	texto.visible = true

	visible = false
