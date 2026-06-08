extends Area2D

func _on_Meta5_body_entered(body):
	if body.name == "Player3":
		print("Meta5 reached!")
