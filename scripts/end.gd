extends Area2D
@export var next_level:PackedScene##the next level that load when you click the "next" button on the end screen
@export var has_next_level:bool = true##determines if there be an "next" button, [br] if set to true, there will "next"[br] if is set to false there wil no "next"  button 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if has_next_level:
		Autoload.next_level = next_level
	else:
		Autoload.next_level = null


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$AnimatedSprite2D.play("open")
		$AnimationPlayer.play("open")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	$ColorRect.queue_free()
	$AnimationPlayer.queue_free()
	$AnimatedSprite2D.queue_free()

	get_tree().change_scene_to_file("res://scenes/control.tscn")


func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
