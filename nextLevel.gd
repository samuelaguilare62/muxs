extends Button

func _on_nextLevel_pressed():
	get_tree().paused = false
	var _result = get_tree().change_scene("res://NIvel2.tscn")
