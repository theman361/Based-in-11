extends LineEdit
@export var base_edit = LineEdit
@export var result = LineEdit
@onready var current_base = base_edit.text.to_int()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("text_submitted",self._on_text_submitted)

func _on_base_edit_text_submitted(new_text) -> void:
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
	
