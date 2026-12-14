extends Area2D

@export var force = 500 ##the force of the jump
@export var accel = 300##the accel seted to the player
@export var desactivate = false## if set to true when it activates it will be an coldown to be reactivated
@export var double_jump = true##if set to true it will recharge the air jump
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D##the sprite
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.play("still")
	sprite.speed_scale = 4
	if desactivate:
		modulate = Color(0.663, 1.0, 1.0, 1.0)
		$GPUParticles2D.process_material.tangential_accel_min = 100.0
	if not double_jump:
		$GPUParticles2D.queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and sprite.animation != "active":
		body.velocity = Vector2.ZERO
		body.accel = accel
		if double_jump:
			body.aldready_jumped = false
		else:
			body.aldready_jumped = true
		body.velocity.y = -force
		if desactivate:
			sprite.play("active")
		else:
			sprite.play("active_2")
		await sprite.animation_finished
		sprite.play("still")
