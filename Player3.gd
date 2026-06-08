extends KinematicBody2D

const SPEED: float = 200.0
const GRAVITY: float = 1900.0
const JUMP_VELOCITY: float = -300.0


var velocity: Vector2 = Vector2.ZERO
var is_dead: bool = false

var can_double_jump: bool = true
var has_used_double_jump: bool = false


var skins: Array = [
	preload("res://skins/untitled.svg"),
	preload("res://skins/skin2.svg"),
	preload("res://skins/skin3.svg"),
	preload("res://skins/skin4.svg"),
	preload("res://skins/skin5.svg"),
	preload("res://skins/skin6.svg")
]


onready var restart_text: Node = get_node("../iu/ReiniciarTexto")
onready var sprite: Sprite = $Sprite

var coyote_timer: Timer
var jump_buffer_timer: Timer


func _ready() -> void:
	sprite.texture = skins[Global.skin_actual]
	
	coyote_timer = Timer.new()
	coyote_timer.one_shot = true
	coyote_timer.wait_time = 0.15
	add_child(coyote_timer)
	
	jump_buffer_timer = Timer.new()
	jump_buffer_timer.one_shot = true
	jump_buffer_timer.wait_time = 0.1
	add_child(jump_buffer_timer)


func _physics_process(delta: float) -> void:
	if is_dead:
		if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(BUTTON_LEFT):
			var _result: int = get_tree().reload_current_scene()
		return
		

	velocity.y += GRAVITY * delta
	
	var direction: float = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED
	
	if direction != 0.0:
		sprite.flip_h = (direction < 0.0)
		

	var was_on_floor: bool = is_on_floor()
	
	velocity = move_and_slide(velocity, Vector2.UP)
	
	var is_on_floor_now: bool = is_on_floor()
	
	
	if is_on_floor_now:
		has_used_double_jump = false
		coyote_timer.stop()
	elif was_on_floor and not is_on_floor_now and velocity.y >= 0.0:
		coyote_timer.start()
		

	if Input.is_action_just_pressed("ui_accept"):
		jump_buffer_timer.start()

	if not jump_buffer_timer.is_stopped() and (is_on_floor_now or not coyote_timer.is_stopped()):
		velocity.y = JUMP_VELOCITY
		coyote_timer.stop()
		jump_buffer_timer.stop()
	elif Input.is_action_just_pressed("ui_accept") and can_double_jump and not has_used_double_jump:
		velocity.y = JUMP_VELOCITY
		has_used_double_jump = true
		jump_buffer_timer.stop()
		

	if position.y > 1000.0:
		morir()


func morir() -> void:
	is_dead = true
	restart_text.visible = true
	visible = false
