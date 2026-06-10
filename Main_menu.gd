extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Settingsmenu.tscn")



func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Charactermenu.tscn")


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Villainsmenu.tscn")


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Environmentmenu.tscn")
