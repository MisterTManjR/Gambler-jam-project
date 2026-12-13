extends Control
var next

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Autoload.next_level == null:
		$Panel/MarginContainer2/HBoxContainer/next.visible = false
		$Panel/MarginContainer/Label/Label2.visible = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_main_menu_button_up() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_next_button_up() -> void:
	get_tree().change_scene_to_packed(Autoload.next_level)
