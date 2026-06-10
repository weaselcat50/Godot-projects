extends Control

class_name Share

static var enviroatlas = preload("res://EnviroAtlas.tres")
static var heratlas1 = preload("res://HerAtlas1.tres")
static var heratlas2 = preload("res://HerAtlas2.tres")
static var heratlas3 = preload("res://HerAtlas3.tres")
static var villatlas = preload("res://VillainAtlas.tres")
static var enviro = preload("res://enviro.tres")
static var vills = preload("res://Villain.tres")
static var envsa: String = ""
static var expa = true
static var expb = true
static var hersa: String = ""
static var vilsa: String = ""
static var choicedict = {"Her1":["", ""], "Her2":["", ""], "Her3":["", ""], "Her4":["", ""], "Her5":["", ""], "Pain":["", ""]}

func _ready() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Mainmenu.tscn")
