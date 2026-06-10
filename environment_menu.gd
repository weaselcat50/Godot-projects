extends Control


func _ready() -> void:
	for n in Share.enviro.get_buttons():
		if Global.envdict[n.name][3] == 2:
			n.disabled = Share.expa
		if Global.envdict[n.name][3] == 3:
			n.disabled = Share.expb
		if n.name == Share.envsa:
			n.button_pressed = true
		n.toggled.connect(_enviropressed)
	Share.enviroatlas.region = Rect2(Global.envdict[Share.enviro.get_pressed_button().name][0], Global.envdict[Share.enviro.get_pressed_button().name][1], 300, 200)
	$choice.texture = Share.enviroatlas
	$Envdiff.text = "Difficulty " + str(Global.envdict[Share.enviro.get_pressed_button().name][2])

func _enviropressed(toggled_on: bool) -> void:
	if toggled_on:
		Share.enviroatlas.region = Rect2(Global.envdict[Share.enviro.get_pressed_button().name][0], Global.envdict[Share.enviro.get_pressed_button().name][1], 300, 200)
		$choice.texture = Share.enviroatlas
		$Envdiff.text = "Difficulty " + str(Global.envdict[Share.enviro.get_pressed_button().name][2])



func _on_button_17_pressed() -> void:
	Share.envsa = Share.enviro.get_pressed_button().name
	get_tree().change_scene_to_file.call_deferred("res://Mainmenu.tscn")


func _on_button_pressed() -> void:
	var check = true
	var envkey = Global.envdict.keys()
	while check == true:
		var renv = envkey.pick_random()
		for n in Share.enviro.get_buttons():
			if n.name == renv and n.disabled == false:
				n.button_pressed = true
				check = false
