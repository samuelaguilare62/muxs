extends Area2D

func _on_Meta4_body_entered(body):
	if body.name == "Player2":
		var _error = get_tree().change_scene("res://Nivel3.tscn")
