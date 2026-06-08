extends Area2D

func _on_Meta_body_entered(body):
	if body.name == "Player":
		var _error = get_tree().change_scene("res://Nivel2.tscn")


