extends Area2D


func _on_Flormala_body_entered(body):
	if body.name == "Player":
		body.morir()
