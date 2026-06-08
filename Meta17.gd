extends Area2D

func _on_Meta17_body_entered(body):
	if body.name == "Player3":
		print("Meta17 reached!")
