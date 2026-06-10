extends Control

func _ready() -> void:
	if Share.expa == false:
		$GridContainer/Exp1.button_pressed = true
		$GridContainer/Exp1.text = "Enabled"
	else:
		$GridContainer/Exp1.button_pressed = false
		$GridContainer/Exp1.text = "Disabled"
	if Share.expb == false:
		$GridContainer/Exp2.button_pressed = true
		$GridContainer/Exp2.text = "Enabled"
	else:
		$GridContainer/Exp2.button_pressed = false
		$GridContainer/Exp2.text = "Disabled"


func _on_button_pressed() -> void:
	if Share.expa == true:
		if Global.envdict.has(Share.envsa) and Global.envdict[Share.envsa][3] == 2:
			Share.envsa = "Freedom"
		if Global.vildict.has(Share.vilsa) and Global.vildict[Share.vilsa][3] == 2:
			Share.vilsa = "Akash"
	if Share.expb == true:
		if Global.envdict.has(Share.envsa) and Global.envdict[Share.envsa][3] == 3:
			Share.envsa = "Freedom"
		if Global.vildict.has(Share.vilsa) and Global.vildict[Share.vilsa][3] == 3:
			Share.vilsa = "Akash"
	get_tree().change_scene_to_file.call_deferred("res://Mainmenu.tscn")


func _on_exp_1_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Share.expa = false
		$GridContainer/Exp1.text = "Enabled"
	else:
		Share.expa = true
		$GridContainer/Exp1.text ="Disabled"


func _on_exp_2_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Share.expb = false
		$GridContainer/Exp2.text = "Enabled"
	else:
		Share.expb = true
		$GridContainer/Exp2.text = "Disabled"
