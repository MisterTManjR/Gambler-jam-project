extends Node
var checkpoint_pos: Vector2
var  next_level:PackedScene
# Called when the node he scene tree for the first time.
func _ready() -> void:
	
	DirAccess.make_dir_absolute("user://expansion")
	
	var expansions = DirAccess.get_files_at("user://expansion")
	for mod in expansions:
		print("user://expansion/"+str(mod))
		#ProjectSettings.load_resource_pack(OS.get_executable_path().get_base_dir().path_join("user://expansion/"+str(mod)))
	print(435)
	print(ProjectSettings.load_resource_pack(("user://expansion/f.pck")))
	print(35)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
