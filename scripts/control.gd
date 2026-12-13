extends Control
var next
#var pause
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.time_scale = 1
	if str(get_parent()).contains("Canvas"):
		visible = false
		get_parent().visible = true
	if Autoload.next_level == null:
		$Panel/MarginContainer2/HBoxContainer/next.visible = false
		$Panel/MarginContainer/Label/Label2.visible = true
	print(get_parent())
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not str(get_parent()).contains("root"):
		if Input.is_action_just_pressed("pause"):
			visible = not visible
	if visible:
		Engine.time_scale = 0
	else:
		Engine.time_scale = 1


func _on_main_menu_button_up() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	Engine.time_scale = 1


func _on_next_button_up() -> void:
	get_tree().change_scene_to_packed(Autoload.next_level)
