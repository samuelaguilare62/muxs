extends StaticBody2D

onready var colision = $CollisionShape2D

func _ready():

	yield(get_tree().create_timer(3), "timeout")

	colision.disabled = true

