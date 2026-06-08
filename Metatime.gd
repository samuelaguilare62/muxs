extends Area2D


func _on_Metatime_body_entered(body):

	if body.name != "Player":
		return

	get_parent().completar_nivel()
