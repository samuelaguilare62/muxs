extends Area2D

func _on_Meta15_body_entered(body):
	if body.name == "Player3":
		print("Meta15 reached!")
