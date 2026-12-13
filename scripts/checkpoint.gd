extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Autoload.checkpoint_pos = global_position + Vector2(0,-40)
		$CollisionShape2D.set_deferred("disabled",true)
		modulate = Color(0.588, 0.588, 0.588)
		$GPUParticles2D.emitting = true
