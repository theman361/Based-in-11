extends LineEdit
@export var base_edit = LineEdit
@export var input_1 = LineEdit
@export var input_2 = LineEdit
@export var result = LineEdit
@export var opp = LineEdit
@onready var current_base = base_edit.text.to_int()
<<<<<<< HEAD



func _on_line_edit_text_submitted(sender:Node) -> void:	
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(int(shared.to_base_10(input_1.text,current_base)),next_base)+shared.base_10_to(int(shared.to_base_10(input_2.text,current_base)),next_base)
		var temp = Expression.new()
		temp.parse(text)
=======
func _ready() -> void :
	text = " "
	_on_line_edit_text_submitted(result)

func _on_line_edit_text_submitted(sender: Node) -> void :
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(int(shared.to_base_10(input_1.text, current_base)), next_base) + shared.base_10_to(int(shared.to_base_10(input_2.text, current_base)), next_base)
		var temp = Expression.new()
		temp.parse(text.replace(" ", "0"))
>>>>>>> e8494e9 (fix)
		text = str(temp.execute())
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
<<<<<<< HEAD
		text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text,current_base)),int(shared.to_base_10(input_2.text,current_base))),next_base)
		current_base = base_edit.text.to_int()
	if text == "0": text = ""
	if sender != result:result._on_line_edit_text_submitted(self)
func _on_base_edit_text_submitted(sender: Node) -> void:
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(int(shared.to_base_10(input_1.text,current_base)),next_base)+shared.base_10_to(int(shared.to_base_10(input_2.text,current_base)),next_base)
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text,current_base)),int(shared.to_base_10(input_2.text,current_base))),next_base)
		current_base = base_edit.text.to_int()
	if text == "0": text = ""
	if sender != result:result._on_line_edit_text_submitted(self)
=======
		text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text, current_base)), int(shared.to_base_10(input_2.text, current_base))), next_base)
		current_base = base_edit.text.to_int()
	if sender != result: result._on_line_edit_text_submitted(self)
func _on_base_edit_text_submitted(sender: Node) -> void :
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(int(shared.to_base_10(input_1.text, current_base)), next_base) + shared.base_10_to(int(shared.to_base_10(input_2.text, current_base)), next_base)
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text, current_base)), int(shared.to_base_10(input_2.text, current_base))), next_base)
		current_base = base_edit.text.to_int()
	if sender != result: result._on_line_edit_text_submitted(self)
>>>>>>> e8494e9 (fix)
