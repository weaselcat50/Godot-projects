extends Control

var hergroup = ButtonGroup.new()
var heroselect = ButtonGroup.new()
var variant = ""

func _ready() -> void:
	for child in $GridContainer.get_children():
		child.button_group = hergroup
		if Global.herdict[child.name][3] == 2:
			child.disabled = Share.expa
		if Global.herdict[child.name][3] == 3:
			child.disabled = Share.expb
		child.toggled.connect(_herpressed)
		hergroup.allow_unpress = true
	for child in $VBoxContainer.get_children():
		child.button_group = heroselect
		if child.name == "Pain":
			child.disabled = Share.expb
		if child.name == Share.hersa:
			child.button_pressed = true
		if Share.choicedict[child.name][0] != "":
			for buttons in hergroup.get_buttons():
				if buttons.name == Share.choicedict[child.name][0]:
					buttons.disabled = true
		child.toggled.connect(_hersel)
	if Share.choicedict[heroselect.get_pressed_button().name][0] != "":
		variant = Share.choicedict[heroselect.get_pressed_button().name][1]
		if Global.herdict[variant][3] == 1:
			Share.heratlas1.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas1
		elif Global.herdict[variant][3] == 2:
			Share.heratlas2.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas2
		else:
			Share.heratlas3.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas3
		$Herdiff.text = "Difficulty " + str(Global.herdict[variant][2])

func _herpressed(toggled_on: bool)-> void:
	if toggled_on:
		if heroselect.get_pressed_button().name == "Pain":
			return
		if Global.herdict[hergroup.get_pressed_button().name][3] == 1:
			Share.heratlas1.region = Rect2(Global.herdict[hergroup.get_pressed_button().name][0], Global.herdict[hergroup.get_pressed_button().name][1], 200, 350)
			$Hchoice.texture = Share.heratlas1
		elif Global.herdict[hergroup.get_pressed_button().name][3] == 2:
			Share.heratlas2.region = Rect2(Global.herdict[hergroup.get_pressed_button().name][0], Global.herdict[hergroup.get_pressed_button().name][1], 200, 350)
			$Hchoice.texture = Share.heratlas2
		else:
			Share.heratlas3.region = Rect2(Global.herdict[hergroup.get_pressed_button().name][0], Global.herdict[hergroup.get_pressed_button().name][1], 200, 350)
			$Hchoice.texture = Share.heratlas3
		variant = str(hergroup.get_pressed_button().name)
		$Herdiff.text = "Difficulty " + str(Global.herdict[hergroup.get_pressed_button().name][2])

func  _hersel(toggled_on: bool) -> void:
	if toggled_on:
		if hergroup.get_pressed_button() != null:
			hergroup.get_pressed_button().button_pressed = false
		if heroselect.get_pressed_button().name == "Pain":
			if Share.choicedict[heroselect.get_pressed_button().name][0] == "":
				variant = "Pain1"
			else:
				variant = Share.choicedict[heroselect.get_pressed_button().name][1]
			Share.heratlas3.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas3
				
		elif Share.choicedict[heroselect.get_pressed_button().name][0] != "":
			variant = Share.choicedict[heroselect.get_pressed_button().name][1]
			if Global.herdict[variant][3] == 1:
				Share.heratlas1.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
				$Hchoice.texture = Share.heratlas1
			elif Global.herdict[variant][3] == 2:
					Share.heratlas2.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
					$Hchoice.texture = Share.heratlas2
			else:
				Share.heratlas3.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
				$Hchoice.texture = Share.heratlas3
			$Herdiff.text = "Difficulty " + str(Global.herdict[variant][2])
		else:
			$Hchoice.texture = null
			$Herdiff.text = ""

func _on_button_pressed() -> void:
	if  variant == "":
		return
	variant = Global.herdict[variant][4]
	if Global.herdict[variant][3] == 2:
		if Share.expa == true:
			_on_button_pressed()
		else:
			Share.heratlas2.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas2
	elif Global.herdict[variant][3] == 3:
		if Share.expb == true:
			_on_button_pressed()
		else:
			Share.heratlas3.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas3
	else:
		if Global.herdict[variant][3] == 1:
			Share.heratlas1.region = Rect2(Global.herdict[variant][0], Global.herdict[variant][1], 200, 350)
			$Hchoice.texture = Share.heratlas1
	
func _on_back_pressed() -> void:
	Share.hersa = heroselect.get_pressed_button().name
	get_tree().change_scene_to_file.call_deferred("res://Mainmenu.tscn")
	
func _on_sethero_pressed() -> void:
	if heroselect.get_pressed_button().name == "Pain":
		Share.choicedict["Pain"][0] = "Pain1"
		Share.choicedict["Pain"][1] = variant
		return
	if hergroup.get_pressed_button() != null:
		if Share.choicedict[heroselect.get_pressed_button().name][0] != "":
			for buttons in hergroup.get_buttons():
				if Share.choicedict[heroselect.get_pressed_button().name][0] == buttons.name:
					buttons.disabled = false
		Share.choicedict[heroselect.get_pressed_button().name][0] = hergroup.get_pressed_button().name
		Share.choicedict[heroselect.get_pressed_button().name][1] = variant
		hergroup.get_pressed_button().disabled = true


func _on_r_hero_pressed() -> void:
	if heroselect.get_pressed_button().name == "Pain":
		var rher = randi_range(1, 4)
		variant = "Pain1"
		for count in rher:
			_on_button_pressed()
	else:
		var check = true
		var herkey = hergroup.get_buttons()
		while check == true:
			var rkey = herkey.pick_random()
			for n in hergroup.get_buttons():
				if n == rkey and n.disabled == false:
					n.button_pressed = true
					check = false
		var rher = Global.herdict[hergroup.get_pressed_button().name][5]
		var rvar = rher
		variant = hergroup.get_pressed_button().name
		for n in rher:
			variant = Global.herdict[hergroup.get_pressed_button().name][4]
			if Global.herdict[variant][3] == 2 and Share.expa == true:
				rvar = rvar - 1
			if Global.herdict[variant][3] == 3 and Share.expb == true:
				rvar = rvar - 1
		rher = randi_range(1, (rvar + 1))
		for n in rher:
			if Global.herdict[variant][3] == 2 and Share.expa == true:
				_on_button_pressed()
			if Global.herdict[variant][3] == 3 and Share.expb == true:
				_on_button_pressed()
			_on_button_pressed()
		
