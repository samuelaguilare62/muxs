extends Label

func _ready():

	var version = str(ProjectSettings.get_setting("application/config/custom_version"))

	text = "MUXS v" + version

