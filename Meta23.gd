extends Area2D

func _on_Meta23_body_entered(body):
	if body.name == "Player3":
		print("Meta23 reached!")
