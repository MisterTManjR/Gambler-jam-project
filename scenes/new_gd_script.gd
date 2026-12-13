extends Control
var button_press_custom
var button_press_scene
var custom_path:String
var button_scene = preload("res://scenes/level_button.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(DirAccess.get_directories_at("res://user://scenes/")+DirAccess.get_files_at("res://scenes/"))
	DirAccess.make_dir_absolute("user://levels")
	DirAccess.make_dir_absolute("user://expansion")
	var res = DirAccess.get_files_at("res://scenes/levels")
	var custom = DirAccess.get_files_at("user://levels")
	var expansions = DirAccess.get_files_at("user://expansion")
	
	
	#print()
	#print(DirAccess.get_files_at("user://"))
	#print(DirAccess.get_directories_at("user://"))
	print("oooooooo")
	var count = 0
	for scene in res:
		count += 1
		#print(scene)
		#print(type_string(scene))
		var button = button_scene.instantiate()
		
		%SplitContainer.add_child(button)
		#print($MarginContainer/Panel/MarginContainer2/Panel/SplitContainer.get_child(count -1))
		%SplitContainer.get_child(count).text = str(scene).replace(".tscn","")
		%SplitContainer.get_child(count).scene = str(scene)
		%SplitContainer.get_child(count).custom = false
	for scene in custom:
		count += 1
		print(scene)
		#print(type_string(scene))
		var button = button_scene.instantiate()
		
		%SplitContainer.add_child(button)
		#print($MarginContainer/Panel/MarginContainer2/Panel/SplitContainer.get_child(count -1))
		%SplitContainer.get_child(count).text = str(scene).replace(".txt","")
		%SplitContainer.get_child(count).text = str(scene).replace(".pcs","")
		if scene.contains(".pyrodamned"):
			%SplitContainer.get_child(count).scene =FileAccess.get_file_as_string("user://levels/"+str(scene))
			print(FileAccess.get_file_as_string("user://levels/"+str(scene)).contains("	"))
			print(4)
		else:
			%SplitContainer.get_child(count).scene = ("user://levels/"+str(scene))
		#print(FileAccess.get_file_as_string("user://levels/"+str(scene)))
		print("next")
		%SplitContainer.get_child(count).custom = true
		
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func change(scene,custom):
	#print("------")
	#print(scene)
	
	#print(type_string(scene))
	button_press_custom = custom
	button_press_scene = str(scene)
	
	$AnimationPlayer.play("change")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	#print(button_press_scene)
	#print(button_scene)
	#print(type_string(button_scene))
	#print(type_string(button_press_scene))
	if button_press_custom:
		if button_press_scene.contains("res://"):
			get_tree().change_scene_to_file(str(button_press_scene)+".remap")
		else:
			get_tree().change_scene_to_file(str(button_press_scene))
			#get_tree().change_scene_to_file(str(button_press_scene))#str(button_press_scene)
		print(str(button_press_scene))
		print((str(str(button_press_scene))))
		#print(DirAccess.get_directories_at("res://")+DirAccess.get_files_at("res://"))
	else:
		get_tree().change_scene_to_file(str(button_press_scene))


func _on_button_button_up() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
