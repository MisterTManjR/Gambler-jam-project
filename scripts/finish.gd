extends Area2D

@export_file("*.tscn") var next_level: String

@onready var ui = $CanvasLayer/Control

var completed = false


func _ready() -> void:
	ui.hide()
	
	if next_level == "":
		$CanvasLayer/Control/Button2.hide()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not completed:
		completed = true
		ui.show()
		body.can_move = false




func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_button_2_pressed() -> void:
	if next_level != "":
		get_tree().change_scene_to_file(next_level)
