extends CanvasLayer

onready var panel = $Control/Panel

func _ready():
	panel.visible = false

func mostrar_victoria():

	panel.visible = true
	
	get_tree().paused = true


