extends Area2D

func _on_Meta8_body_entered(body):
	if body.name == "Player3":
		print("Meta8 reached!")
