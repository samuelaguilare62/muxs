extends RigidBody2D

var activada = false

func _ready():
	mode = RigidBody2D.MODE_STATIC
	# Desactivar la gravedad inicialmente para que no caiga por error
	gravity_scale = 0

func _on_AreaActivacion_body_entered(body):
	if activada:
		return
	
	# Verificar que quien entra es el jugador
	if body.has_method("morir") or body.is_in_group("player"):
		activada = true
		
		# Esperar un momento antes de activar la caída
		yield(get_tree().create_timer(0.10), "timeout")
		
		# Activar la física
		mode = RigidBody2D.MODE_RIGID
		gravity_scale = 1
		linear_velocity.y = 280

func _on_AreaDano_body_entered(body):
	# Verificar que el cuerpo que entra tiene el método morir
	if body.has_method("morir"):
		# Pequeña pausa para asegurar que el jugador ya está en el área
		yield(get_tree().create_timer(0.05), "timeout")
		body.morir()
