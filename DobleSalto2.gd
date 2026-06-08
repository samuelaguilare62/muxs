extends Area2D

func _on_DobleSalto2_body_entered(body):
	if body.name == "Player":
		body.can_double_jump = true
		queue_free()

