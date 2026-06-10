extends Control


func _ready() -> void:
	for n in Share.vills.get_buttons():
		if Global.vildict[n.name][3] == 2:
			n.disabled = Share.expa
		if Global.vildict[n.name][3] == 3:
			n.disabled = Share.expb
		if n.name == Share.vilsa:
			n.button_pressed = true
		n.toggled.connect(_villspressed)
	Share.villatlas.region = Rect2(Global.vildict[Share.vills.get_pressed_button().name][0], Global.vildict[Share.vills.get_pressed_button().name][1], 300, 200)
	$Vchoice.texture = Share.villatlas
	$Vildiff.text = "Difficulty " + str(Global.vildict[Share.vills.get_pressed_button().name][2])
	
func _villspressed(toggled_on: bool) -> void:
	if toggled_on:
		Share.villatlas.region = Rect2(Global.vildict[Share.vills.get_pressed_button().name][0], Global.vildict[Share.vills.get_pressed_button().name][1], 300, 200)
		$Vchoice.texture = Share.villatlas
		$Vildiff.text = "Difficulty " + str(Global.vildict[Share.vills.get_pressed_button().name][2])


func _on_button_pressed() -> void:
	Share.vilsa = Share.vills.get_pressed_button().name
	get_tree().change_scene_to_file.call_deferred("res://Mainmenu.tscn")



func _on_button_2_pressed() -> void:
	var check = true
	var vilkey = Global.vildict.keys()
	while check == true:
		var rvil = vilkey.pick_random()
		for n in Share.vills.get_buttons():
			if n.name == rvil and n.disabled == false:
				n.button_pressed = true
				check = false
