extends LineEdit
@export var base_edit = LineEdit
@export var result = LineEdit
@onready var current_base = base_edit.text.to_int()
<<<<<<< HEAD
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("text_submitted",self._on_text_submitted)

func _on_base_edit_text_submitted(new_text) -> void:
	if text != "0" and editable:
		var next_base = base_edit.text.to_int()
		var temp_bool = true
	#for x in str(shared.base_10_to(int(shared.to_base_10(text,current_base)),next_base)):
	#	if x not in new_text: temp_bool = false
	#	print(temp_bool)
#	if temp_bool:
	text = shared.base_10_to(int(shared.to_base_10(text,current_base)),next_base)
	if text == "0": text = ""
	print(shared.base_10_to(int(shared.to_base_10(text,current_base)),next_base))
	current_base = next_base
	result._on_line_edit_text_submitted(self)
func _on_text_submitted(new_text) -> void:
	base_edit._on_text_submitted(base_edit.text)
	
=======

func _ready() -> void :
	if text == "": text = " "
	connect("text_submitted", self._on_text_submitted)
	connect("text_changed", self._on_text_changed)

func _on_base_edit_text_submitted(new_text) -> void :
	var next_base = base_edit.text.to_int()
	var temp_bool = true




	text = shared.base_10_to(int(shared.to_base_10(text, current_base)), next_base)
	print(shared.base_10_to(int(shared.to_base_10(text, current_base)), next_base))
	current_base = next_base
	result._on_line_edit_text_submitted(self)
func _on_text_submitted(new_text) -> void :
	base_edit._on_text_submitted(base_edit.text)
func _on_text_changed(new_text):
	if " " in text: text = text.replace(" ", "")
	if text == "": text = " "
>>>>>>> e8494e9 (fix)
