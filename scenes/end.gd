extends Area2D
@export var next_level:PackedScene
@export var has_next_level:bool = true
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
	$Control.visible = true
	get_tree().change_scene_to_file("res://scenes/control.tscn")
	$Control.next = next_level

func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
