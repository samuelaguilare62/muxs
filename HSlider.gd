extends HSlider

func _ready():
	value = Global.sensibilidad

func _on_HSlider_value_changed(new_value):
	print("Sensibilidad cambiada a: ", new_value)
	Global.sensibilidad = new_value
	Global.guardar_datos()
