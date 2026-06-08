extends Area2D


func _on_limt_body_entered(body):
	if body.name == "Player":
		body.morir()

