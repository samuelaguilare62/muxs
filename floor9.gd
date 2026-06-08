extends StaticBody2D

export var velocidad = 5.0
export var max_rotacion = 20.0

var player = null

# warning-ignore:unused_argument
func _process(delta):

	if player != null:

		if player.global_position.x < global_position.x:
			rotation_degrees -= velocidad

		elif player.global_position.x > global_position.x:
			rotation_degrees += velocidad

	else:
		# Regresa al centro poco a poco
		rotation_degrees = lerp(rotation_degrees, 0.0, 0.1)

	rotation_degrees = clamp(rotation_degrees, -max_rotacion, max_rotacion)
