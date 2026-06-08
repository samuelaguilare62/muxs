extends Sprite

func _ready():
	visible = false

func _on_Area2D_body_entered(body):
	if body.name == "Player":
		visible = true

func _on_Area2D_body_exited(body):
	if body.name == "Player":
		visible = false
