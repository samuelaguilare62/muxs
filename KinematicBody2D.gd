extends KinematicBody2D


var velocity = Vector2()

var gravedad = 900
var velocidad_horizontal = 200

func _ready():

	# dirección aleatoria izquierda o derecha
	if randf() < 0.5:
		velocity.x = velocidad_horizontal
	else:
		velocity.x = -velocidad_horizontal

func _physics_process(delta):

	# gravedad
	velocity.y += gravedad * delta

	# mover roca
	velocity = move_and_slide(velocity, Vector2.UP)

	# rotación
	rotation += 3 * delta

	# eliminar roca cuando cae
	if position.y > 1200:
		queue_free()
