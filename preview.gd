extends TextureRect


var skins = [
	preload("res://skins/skin.svg"),
	preload("res://skins/skin2.svg"),
	preload("res://skins/skin3.svg"),
	preload("res://skins/skin4.svg"),
	preload("res://skins/skin5.svg"),
	preload("res://skins/skin6.svg")
]

func _ready():

	texture = skins[Global.skin_actual]
