extends StaticBody2D

var activado = false

func _ready():
	var _result = $Area2D.connect("body_entered", self, "_al_tocar")

func _al_tocar(body):
	if body.name == "Player" and activado == false:
		activado = true
		$Timer.start()

func _on_Timer_timeout():
	visible = false
	$CollisionShape2D.disabled = true
