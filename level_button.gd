extends Button
var scene
var custom
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(str(scene) + "3")
	print(99999999)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_up() -> void:
	print(scene)
	get_tree().get_root().get_child(1).change(scene,custom)
