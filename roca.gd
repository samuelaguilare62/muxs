extends KinematicBody2D

var velocity = Vector2()

export var gravedad = 6000
var activada = false

func _physics_process(delta):

	if activada:

		velocity.y += gravedad * delta
		velocity = move_and_slide(velocity, Vector2.UP)

		for i in range(get_slide_count()):

			var collision = get_slide_collision(i)

			if collision.collider.name == "Player":

				collision.collider.morir()


func _on_Area2D_body_entered(body):

	# Detectar jugador
	if body.name == "Player":

		activada = true
