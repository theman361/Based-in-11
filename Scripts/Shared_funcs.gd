class_name shared extends Resource
<<<<<<< HEAD
# credit to godot docs for these two funcs
static  func save_to_file(content):
=======

static func save_to_file(content):
>>>>>>> e8494e9 (fix)
	var file = FileAccess.open("user://save_game.dat", FileAccess.WRITE)
	file.store_string(JSON.stringify(content))

static func load_from_file():
	var file = FileAccess.open("user://save_game.dat", FileAccess.READ)
	if file != null:
		var content = JSON.parse_string(file.get_as_text())
		print(content)
		if content is Array:
			return content
	return []
static var beaten_levels = load_from_file()
static var allowed_nums = {
<<<<<<< HEAD
	"00"  :[{"0":3,"1":3,"2":3,"3":3,"4":3,"5":3,"6":3,"7":3,"8":3,"9":3,"-":120},["2","3","4","5","6","7","8","9","10"]],
	"01"  :[{"0":0,"1":0,"2":0,"3":1,"4":2,"5":0,"6":0,"7":0,"8":1,"9":0,"-":120},["10"]],
	"02"  :[{"0":0,"1":2,"2":0,"3":0,"4":2,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["10"]],
	"03"  :[{"0":0,"1":0,"2":0,"3":1,"4":1,"5":2,"6":0,"7":0,"8":0,"9":0,"-":120},["10"]],
	"04"  :[{"0":0,"1":0,"2":2,"3":0,"4":1,"5":0,"6":0,"7":0,"8":0,"9":1,"-":120},["10"]],
	"05"  :[{"0":0,"1":2,"2":1,"3":0,"4":1,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["8"]],
	"06"  :[{"0":0,"1":2,"2":1,"3":1,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["2","4","5"]],
	"07"  :[{"0":1,"1":4,"2":0,"3":0,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["2"]],
	"08"  :[{"0":0,"1":3,"2":2,"3":0,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["3"]],
	"09"  :[{"0":0,"1":3,"2":2,"3":0,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["10"]],
	"10"  :[{"0":0,"1":2,"2":1,"3":2,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["4"]],
	"11"  :[{"0":2,"1":0,"2":1,"3":0,"4":0,"5":1,"6":0,"7":0,"8":0,"9":0,"-":120},["6","8","10"]],
	"12"  :[{"0":1,"1":2,"2":2,"3":1,"4":1,"5":0,"6":1,"7":0,"8":0,"9":0,"-":120},["7"]],
	"13"  :[{"0":0,"1":0,"2":3,"3":0,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["10"]],
	"14"  :[{"0":0,"1":1,"2":1,"3":1,"4":1,"5":1,"6":1,"7":1,"8":0,"9":0,"-":120},["9"]],
	"15"  :[{"0":4,"1":5,"2":0,"3":0,"4":0,"5":0,"6":0,"7":0,"8":0,"9":0,"-":120},["2"]],
	"16"  :[{"0":2,"1":2,"2":1,"3":1,"4":2,"5":1,"6":1,"7":1,"8":1,"9":1,"-":120},["8"]]}
static var base_symbol = {
	0:"0",
	1:"1",
	2:"2",
	3:"3",
	4:"4",
	5:"5",
	6:"6",
	7:"7",
	8:"8",
	9:"9",
=======
	"00": [{" ": 120, "0": 3, "1": 3, "2": 3, "3": 3, "4": 3, "5": 3, "6": 3, "7": 3, "8": 3, "9": 3, "-": 120}, ["2", "3", "4", "5", "6", "7", "8", "9", "10"]], 
	"01": [{" ": 120, "0": 0, "1": 0, "2": 0, "3": 1, "4": 2, "5": 0, "6": 0, "7": 0, "8": 1, "9": 0, "-": 120}, ["10"]], 
	"02": [{" ": 120, "0": 0, "1": 2, "2": 0, "3": 0, "4": 2, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["10"]], 
	"03": [{" ": 120, "0": 0, "1": 0, "2": 0, "3": 1, "4": 1, "5": 2, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["10"]], 
	"04": [{" ": 120, "0": 0, "1": 0, "2": 2, "3": 0, "4": 1, "5": 0, "6": 0, "7": 0, "8": 1, "9": 0, "-": 120}, ["10"]], 
	"05": [{" ": 120, "0": 0, "1": 2, "2": 1, "3": 0, "4": 1, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["8"]], 
	"06": [{" ": 120, "0": 0, "1": 2, "2": 1, "3": 1, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["2", "4", "5"]], 
	"07": [{" ": 120, "0": 2, "1": 5, "2": 0, "3": 0, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["2"]], 
	"08": [{" ": 120, "0": 0, "1": 3, "2": 2, "3": 0, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["3"]], 
	"09": [{" ": 120, "0": 0, "1": 3, "2": 2, "3": 0, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["10"]], 
	"10": [{" ": 120, "0": 0, "1": 2, "2": 1, "3": 2, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["4"]], 
	"11": [{" ": 120, "0": 0, "1": 0, "2": 1, "3": 0, "4": 0, "5": 1, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["6", "8", "10"]], 
	"12": [{" ": 120, "0": 1, "1": 2, "2": 2, "3": 1, "4": 1, "5": 0, "6": 1, "7": 0, "8": 0, "9": 0, "-": 120}, ["7"]], 
	"13": [{" ": 120, "0": 0, "1": 0, "2": 3, "3": 0, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["10"]], 
	"14": [{" ": 120, "0": 0, "1": 1, "2": 1, "3": 1, "4": 1, "5": 1, "6": 1, "7": 1, "8": 0, "9": 0, "-": 120}, ["9"]], 
	"15": [{" ": 120, "0": 4, "1": 5, "2": 0, "3": 0, "4": 0, "5": 0, "6": 0, "7": 0, "8": 0, "9": 0, "-": 120}, ["2"]], 
	"16": [{" ": 120, "0": 2, "1": 2, "2": 1, "3": 1, "4": 2, "5": 1, "6": 1, "7": 1, "8": 1, "9": 1, "-": 120}, ["8"]]}
static var base_symbol = {
	0: "0", 
	1: "1", 
	2: "2", 
	3: "3", 
	4: "4", 
	5: "5", 
	6: "6", 
	7: "7", 
	8: "8", 
	9: "9", 
>>>>>>> e8494e9 (fix)
	"0": 0, 
	"1": 1, 
	"2": 2, 
	"3": 3, 
	"4": 4, 
	"5": 5, 
	"6": 6, 
	"7": 7, 
	"8": 8, 
<<<<<<< HEAD
	"9": 9,
	"-":"-"
	}

@warning_ignore("integer_division")
static var opp_symbol={
	"":func(_y:int,_x:=0):return 0,
	"+":func(y:int,x:=0):return x+y,
	"-":func(x:int,y:=0):return x-y,
	"*":func(y:int,x:=1):return x*y,
	"/":func(y:int,x:=1):return (y/x if x != 0 else 0),
	"|":func(y,x=""):return int(str(x)+str(y))
}

static func to_base_10(to_convert,base:int):
	var base_10 = 0
	var neg = (abs(int(to_convert)) != int(to_convert)) or str(to_convert).left(1) == "-"
	for i in str(to_convert).length():
		if str(shared.base_symbol[to_convert.reverse()[i]]) == "-": 
			continue
		base_10 += shared.base_symbol[to_convert.reverse()[i]] * (base**i)
	base_10 = str(base_10)
	if neg:base_10 = "-" + base_10
	if base_10 == "0": base_10=""
	return str(base_10)
static func base_10_to(to_convert:int,base:int):
	var return_ = ""
	var to_convert_const = to_convert
	if to_convert == 0: return "0"
	while to_convert != 0:
		return_ = shared.base_symbol[abs(to_convert%base-to_convert%1)] + return_
		if abs(to_convert%base-to_convert%1) == to_convert%base-to_convert%1:
			to_convert = floor(float(to_convert)/float(base))
		else:
			to_convert = ceil(float(to_convert)/float(base))
		#print(abs(to_convert%base-to_convert%1))
		#print(to_convert%base-to_convert%1)
	if abs(to_convert_const) != to_convert_const:
		return_ = "-" +return_
	if return_ == "0": return_ = ""
	return return_
	
=======
	"9": 9, 
	"-": "-", 
	" ": 0
	}

@warning_ignore("integer_division")
static var opp_symbol = {
	"": func(_y: int, _x: = 0): return 0, 
	"+": func(y: int, x: = 0): return x + y, 
	"-": func(x: int, y: = 0): return x - y, 
	"*": func(y: int, x: = 1): return x * y, 
	"/": func(y: int, x: = 1): return (y / x if x != 0 else 0), 
	"|": func(y, x = ""): return int(str(x) + str(y))
}

static func to_base_10(to_convert, base: int):
	var base_10 = 0
	var neg = (abs(int(to_convert)) != int(to_convert)) or str(to_convert).left(1) == "-"
	for i in str(to_convert).length():
		if str(shared.base_symbol[to_convert.reverse()[i]]) == "-":
			continue
		base_10 += shared.base_symbol[to_convert.reverse()[i]] * (base ** i)
	base_10 = str(base_10)
	if neg: base_10 = "-" + base_10
	if base_10 == "0": base_10 = " "
	return base_10
static func base_10_to(to_convert: int, base: int):
	var return_ = ""
	var to_convert_const = to_convert
	if to_convert == 0: return " "
	while to_convert != 0:
		return_ = shared.base_symbol[abs(to_convert % base - to_convert % 1)] + return_
		if abs(to_convert % base - to_convert % 1) == to_convert % base - to_convert % 1:
			to_convert = floor(float(to_convert) / float(base))
		else:
			to_convert = ceil(float(to_convert) / float(base))


	if abs(to_convert_const) != to_convert_const:
		return_ = "-" + return_
	if return_ == "0": return_ = " "
	return return_
>>>>>>> e8494e9 (fix)
