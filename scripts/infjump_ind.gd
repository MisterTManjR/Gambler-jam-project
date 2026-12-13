extends CanvasLayer

@onready var ind: Control = $Control

var fade_tween: Tween
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ind.modulate.a = 0.0
	
func fade_ind(target: float) -> void:
	if fade_tween and fade_tween.is_running():##prevent overlapp
		fade_tween.kill()
	fade_tween = create_tween()
	fade_tween.tween_method(set_ind_a,ind.modulate.a,target,0.15)
	
func set_ind_a(value: float) -> void:
	var color = ind.modulate
	color.a = value
	ind.modulate = color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
