extends LineEdit
@onready var nums = $nums_left
@onready var bases = $bases_
@onready var allowed_nums_copy = shared.allowed_nums[str(get_tree().current_scene.name)][0]
@onready var text_
<<<<<<< HEAD
func _ready() -> void:
=======
func _ready() -> void :
>>>>>>> e8494e9 (fix)
	var temp0 = Expression.new()
	temp0.parse(text)
	text = str(temp0.execute())
	text_ = text
	nums.text = "nums left:\n"
	for x in allowed_nums_copy:
		if allowed_nums_copy[x] < 1 or allowed_nums_copy[x] > 99: continue
<<<<<<< HEAD
		nums.text = nums.text + str(x) +": "+ str(allowed_nums_copy[x]) + "\n"
=======
		nums.text = nums.text + str(x) + ": " + str(allowed_nums_copy[x]) + "\n"
>>>>>>> e8494e9 (fix)
	for x in shared.allowed_nums[str(get_tree().current_scene.name)][1]:
		bases.text = bases.text + x + ","
	bases.text = bases.text.left(-1)
	_on_text_submitted("stop")
<<<<<<< HEAD
func _on_text_submitted(new_text: String) -> void:
=======
func _on_text_submitted(new_text: String) -> void :
>>>>>>> e8494e9 (fix)
	var temp0 = Expression.new()
	temp0.parse(text)
	text = str(temp0.execute())
	if not (text in shared.allowed_nums[str(get_tree().current_scene.name)][1]):
		text = text_
<<<<<<< HEAD
		return 
	var temp = get_tree().get_nodes_in_group("Base").filter(func(x):return x in get_tree().get_nodes_in_group("Editable"))
=======
		return
	var temp = get_tree().get_nodes_in_group("Base").filter( func(x): return x in get_tree().get_nodes_in_group("Editable"))
>>>>>>> e8494e9 (fix)
	var temp2 = []
	var temp3 = ""
	for x in temp:
		if x in get_tree().get_nodes_in_group("Results"): continue
		temp2.append(Array(x.text.split("")).min())
		temp3 += x.text
	temp2 = int(temp2.max())
	allowed_nums_copy = shared.allowed_nums[str(get_tree().current_scene.name)][0].duplicate()
	print(shared.allowed_nums[str(get_tree().current_scene.name)][1])
	var temp_bool = true
	for x in temp3:
<<<<<<< HEAD
		allowed_nums_copy[x] = allowed_nums_copy[x]- 1
		if allowed_nums_copy[x] <0: temp_bool = false
	if new_text not in shared.allowed_nums[str(get_tree().current_scene.name)][1]:temp_bool = false
	nums.text = "nums left:\n"
	for x in allowed_nums_copy:
		if allowed_nums_copy[x] < 1 or allowed_nums_copy[x] > 99: continue
		nums.text = nums.text + str(x) +": "+ str(allowed_nums_copy[x]) + "\n"
=======
		allowed_nums_copy[x] = allowed_nums_copy[x] - 1
		if allowed_nums_copy[x] < 0: temp_bool = false
	if new_text not in shared.allowed_nums[str(get_tree().current_scene.name)][1]: temp_bool = false
	nums.text = "nums left:\n"
	for x in allowed_nums_copy:
		if allowed_nums_copy[x] < 1 or allowed_nums_copy[x] > 99: continue
		nums.text = nums.text + str(x) + ": " + str(allowed_nums_copy[x]) + "\n"
>>>>>>> e8494e9 (fix)
	text_ = text
	print(temp_bool)
	if new_text == "stop": return
	elif new_text.to_int() > 10 and temp_bool:
		text = "10"
<<<<<<< HEAD
		get_tree().call_group("Base","_on_base_edit_text_submitted",allowed_nums_copy)
	elif new_text.to_int() < temp2+1 and temp_bool:
		text = str(temp2+1)
		get_tree().call_group("Base","_on_base_edit_text_submitted",allowed_nums_copy)
	elif temp_bool:
		get_tree().call_group("Base","_on_base_edit_text_submitted",allowed_nums_copy)
		
=======
		get_tree().call_group("Base", "_on_base_edit_text_submitted", allowed_nums_copy)
	elif new_text.to_int() < temp2 + 1 and temp_bool:
		text = str(temp2 + 1)
		get_tree().call_group("Base", "_on_base_edit_text_submitted", allowed_nums_copy)
	elif temp_bool:
		get_tree().call_group("Base", "_on_base_edit_text_submitted", allowed_nums_copy)
>>>>>>> e8494e9 (fix)
