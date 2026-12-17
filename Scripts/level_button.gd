extends TextureButton
@onready var label = $Label
func _ready() -> void :

	if label.text in shared.beaten_levels:
		label.show()
		label.add_theme_color_override("font_color", Color("FFFFFF"))
	elif str(int(label.text) - 1) in shared.beaten_levels or "0" + str(int(label.text) - 1) in shared.beaten_levels or label.text == "01":
		label.show()
		label.add_theme_color_override("font_color", Color("FF0000"))
	else:
		label.hide()
		disabled = true
func _on_pressed() -> void :
	get_tree().change_scene_to_file("res://scenes/levels/" + label.text + ".tscn")
