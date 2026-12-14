extends Area2D
@export var gravity_dir = Vector2(0,1)## the dir. 0,1 is up and  0,-1 is down
@export var gravity_force = 980.0##in px per second

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity_direction = gravity_dir
	gravity = gravity_force
	$GPUParticles2D.process_material.direction = Vector3(gravity_dir.x,gravity_dir.y,0)
	$GPUParticles2D.process_material.initial_velocity_min = gravity_force / 200
	$GPUParticles2D.amount *= (scale.x + scale.y) / 1.5


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.in_gravity_zone = true
		body.upward_force = 0
		



func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.in_gravity_zone = false
