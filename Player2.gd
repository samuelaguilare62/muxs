extends KinematicBody2D

const FORWARD_SPEED = 250.0
const GRAVITY = 1000.0
const FLAP_FORCE = -350.0

var velocity = Vector2.ZERO
var is_dead = false
var game_started = false

var skins = [
	preload("res://skins/untitled.svg"),
	preload("res://skins/skin2.svg"),
	preload("res://skins/skin3.svg"),
	preload("res://skins/skin4.svg"),
	preload("res://skins/skin5.svg"),
	preload("res://skins/skin6.svg")
]

onready var restart_text = get_node("../iu/ReiniciarTexto")
onready var sprite = $Sprite


func _ready():
	sprite.texture = skins[Global.skin_actual]


func _physics_process(delta):

	# Reiniciar si murió
	if is_dead:
		if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(BUTTON_LEFT):
			get_tree().reload_current_scene()
		return

	
	# Antes de empezar el juego
	if !game_started:

		# Mantener quieto al jugador
		velocity.x = 0
		velocity.y = 0

		# Empezar al tocar
		if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(BUTTON_LEFT):
			game_started = true
			velocity.y = FLAP_FORCE

		move_and_slide(velocity, Vector2.UP)
		return

	
	# Movimiento automático hacia delante
	velocity.x = FORWARD_SPEED

	
	# Aplicar gravedad
	velocity.y += GRAVITY * delta

	
	# Impulso tipo Flappy
	if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(BUTTON_LEFT):
		velocity.y = FLAP_FORCE

	
	# Movimiento
	velocity = move_and_slide(velocity, Vector2.UP)

	
	# Rotación visual
	if velocity.y < 0:
		rotation_degrees = -20
	else:
		rotation_degrees = lerp(rotation_degrees, 70.0, 4 * delta)

	
	# Morir si cae fuera del mapa
	if position.y > 1200:
		morir()


func morir():
	is_dead = true
	restart_text.visible = true
	visible = false
