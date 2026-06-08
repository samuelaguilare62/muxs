extends Node

onready var roca_original = $"/root/Nivel1/roca"

func _on_Timer_timeout():
	var nueva_roca = roca_original.duplicate()
	get_parent().add_child(nueva_roca)
	nueva_roca.position = Vector2(300, 100)
	nueva_roca.show()
