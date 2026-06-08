extends Area2D

func _on_Meta22_body_entered(body):
	if body.name == "Player3":
		print("Meta22 reached!")
