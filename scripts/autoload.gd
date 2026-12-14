extends Node
var checkpoint_pos: Vector2
var  next_level:PackedScene
# Called when the node he scene tree for the first time.
func _ready() -> void:
	
	DirAccess.make_dir_absolute("user://expansion")
	
	var expansions = DirAccess.get_files_at("user://expansion")
	for mod in expansions:
		#print("user://expansion/"+str(mod))
		print(ProjectSettings.load_resource_pack(("user://expansion/"+mod)))
		#ProjectSettings.load_resource_pack(OS.get_executable_path().get_base_dir().path_join("user://expansion/"+str(mod)))
	
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("to_menu"):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	if Input.is_action_just_pressed("to_level_select"):
		get_tree().change_scene_to_file("res://scenes/level_select.tscn")
	
		
