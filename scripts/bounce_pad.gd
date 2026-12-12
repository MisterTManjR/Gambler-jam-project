extends Area2D

const force = -500
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.play("still")
	sprite.speed_scale = 4


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and sprite.animation != "active":
		body.velocity.y = force
		sprite.play("active")
		await sprite.animation_finished
		sprite.play("still")
