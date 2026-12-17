extends LineEdit
const LABEL = preload("res://scenes/YOU WON.tscn")
@export var base_edit = LineEdit
@export var input_1 = LineEdit
@export var input_2 = LineEdit
@export var opp = LineEdit
@onready var current_base = base_edit.text.to_int()
<<<<<<< HEAD
func _on_line_edit_text_submitted(sender: Node) -> void:
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		var text_ = shared.base_10_to(int(shared.to_base_10(input_1.text,current_base)),next_base)+shared.base_10_to(int(shared.to_base_10(input_2.text,current_base)),next_base)
		var temp = Expression.new()
		temp.parse(text_)
		if text == "0": text = ""
		else:text = str(temp.execute())
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		var text_ = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text,current_base)),int(shared.to_base_10(input_2.text,current_base))),next_base)
		var temp = Expression.new()
		temp.parse(text_)
		if text == "0": text = ""
		else:text = str(temp.execute())
		current_base = base_edit.text.to_int()
	_on_text_changed(text)
	if input_1 == sender:input_2._on_line_edit_text_submitted(self)
	elif input_2 == sender:input_1._on_line_edit_text_submitted(self)
func _on_base_edit_text_submitted(new_text: String) -> void:
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		if text == "0": text = ""
		else:text = shared.base_10_to(int(shared.to_base_10(input_1.text,current_base)),next_base)+shared.base_10_to(int(shared.to_base_10(input_2.text,current_base)),next_base)
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		if text == "0": text = ""
		else:text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text,current_base)),int(shared.to_base_10(input_2.text,current_base))),next_base)
		current_base = base_edit.text.to_int()
	_on_text_changed(text)

func _on_text_changed(new_text: String) -> void:
	var temp = true
	var temp_arr = ""
	var allowed_nums_copy = shared.allowed_nums[str(get_tree().current_scene.name)][0].duplicate()
	for x in get_tree().get_nodes_in_group("Base").filter(func(x):return x in get_tree().get_nodes_in_group("Editable")):
		temp_arr += x.text
	for x in temp_arr:
		allowed_nums_copy[x] -= 1
	for x in allowed_nums_copy:if allowed_nums_copy[x] < 0:temp = false
	if text == "11" and temp: 
		var label = LABEL.instantiate()
		label.set_position(Vector2(380.0,538.0))
		var label2 = LABEL.instantiate()
		label2.set_position(Vector2(380.0,0))
=======
func _ready() -> void : text = " "
func _on_line_edit_text_submitted(sender: Node) -> void :
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		var text_ = shared.base_10_to(int(shared.to_base_10(input_1.text, current_base)), next_base) + shared.base_10_to(int(shared.to_base_10(input_2.text, current_base)), next_base)
		var temp = Expression.new()
		temp.parse(text_)
		text = str(temp.execute())
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		var text_ = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text, current_base)), int(shared.to_base_10(input_2.text, current_base))), next_base)
		var temp = Expression.new()
		temp.parse(text_ if text_ != " " else "\"\"+\" \"")
		text = str(temp.execute())
		current_base = base_edit.text.to_int()
	_on_text_changed(text)
	if input_1 == sender: input_2._on_line_edit_text_submitted(self)
	elif input_2 == sender: input_1._on_line_edit_text_submitted(self)
func _on_base_edit_text_submitted(new_text: String) -> void :
	if opp.text == "|":
		var next_base = base_edit.text.to_int()
		if text == "0": text = " "
		else: text = shared.base_10_to(int(shared.to_base_10(input_1.text, current_base)), next_base) + shared.base_10_to(int(shared.to_base_10(input_2.text, current_base)), next_base)
		current_base = base_edit.text.to_int()
	else:
		var next_base = base_edit.text.to_int()
		if text == "0": text = " "
		else: text = shared.base_10_to(shared.opp_symbol[opp.text].call(int(shared.to_base_10(input_1.text, current_base)), int(shared.to_base_10(input_2.text, current_base))), next_base)
		current_base = base_edit.text.to_int()
	_on_text_changed(text)

func _on_text_changed(new_text: String) -> void :
	var temp = true
	var temp_arr = ""
	var allowed_nums_copy = shared.allowed_nums[str(get_tree().current_scene.name)][0].duplicate()
	for x in get_tree().get_nodes_in_group("Base").filter( func(x): return x in get_tree().get_nodes_in_group("Editable")):
		temp_arr += x.text
	if input_1.input_1.text == " ": temp = false
	if input_1.input_2.text == " ": temp = false
	if input_2.input_1.text == " ": temp = false
	if input_2.input_2.text == " ": temp = false
	for x in temp_arr:
		allowed_nums_copy[x] -= 1
	for x in allowed_nums_copy: if allowed_nums_copy[x] < 0: temp = false
	if text == "11" and temp:
		var label = LABEL.instantiate()
		label.set_position(Vector2(380.0, 538.0))
		var label2 = LABEL.instantiate()
		label2.set_position(Vector2(380.0, 0))
>>>>>>> e8494e9 (fix)
		get_tree().current_scene.add_child(label)
		get_tree().current_scene.add_child(label2)
		await get_tree().create_timer(2).timeout
		if not is_inside_tree():
<<<<<<< HEAD
			return 
		if not get_tree().current_scene.name in shared.beaten_levels: 
=======
			return
		if not get_tree().current_scene.name in shared.beaten_levels:
>>>>>>> e8494e9 (fix)
			shared.beaten_levels.append(get_tree().current_scene.name)
			shared.save_to_file(shared.beaten_levels)
		get_tree().change_scene_to_file("res://scenes/level select.tscn")
