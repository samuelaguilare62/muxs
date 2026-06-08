extends Area2D


func _on_Meta3_body_entered(body):
	if body.name == "Player":
		body.morir()

