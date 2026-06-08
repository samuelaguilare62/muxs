extends Area2D

func _on_Meta19_body_entered(body):
	if body.name == "Player3":
		print("Meta19 reached!")
