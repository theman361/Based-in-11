extends LineEdit
@export var base_edit = LineEdit
@export var result = LineEdit
@onready var current_base = base_edit.text.to_int()

func _ready() -> void :
	if text == "": text = " "
	connect("text_submitted", self._on_text_submitted)
	connect("text_changed", self._on_text_changed)

func _on_base_edit_text_submitted(new_text) -> void :
	var next_base = base_edit.text.to_int()
	var temp_bool = true
	if text != "0" and editable:
		text = shared.base_10_to(int(shared.to_base_10(text, current_base)), next_base)
		print(shared.base_10_to(int(shared.to_base_10(text, current_base)), next_base))
	current_base = next_base
	result._on_line_edit_text_submitted(self)
func _on_text_submitted(new_text) -> void :
	base_edit._on_text_submitted(base_edit.text)
func _on_text_changed(new_text):
	if " " in text: text = text.replace(" ", "")
	if text == "": text = " "
