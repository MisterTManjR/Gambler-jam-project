
extends CharacterBody2D
var last_dir:int
var accel:int
var aldready_in_air:bool
var state = "ilde"
const const_speed:int = 200
const jump:int = -350
const accel_speed = 5
@onready var sprite:AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	Engine.time_scale = 1
	#var coyota_timer := Timer.new()
	#coyota_timer.name = "coyota time"
	#coyota_timer.one_shot = true
	#coyota_timer.wait_time = 0.1
	#add_child(coyota_timer)
	#
	#var buffer_timer := Timer.new()
	#buffer_timer.name = "input buffer"
	#buffer_timer.one_shot = true
	#buffer_timer.wait_time = 0.1
	#add_child(buffer_timer)
	#
	#var dir_timer := Timer.new()
	#dir_timer.name = "last dir"
	#dir_timer.one_shot = true
	#dir_timer.wait_time = 0.2
	#add_child(dir_timer)
	
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	print("======================================")
	if not is_on_floor():
		velocity += get_gravity() * delta
		if not aldready_in_air:
			aldready_in_air = true
			$"coyota time".start()
	else:
		aldready_in_air = false
		if not $"input buffer".is_stopped():
			velocity.y = jump
			# the jump happened so forget the buffered press
			$"input buffer".stop()
	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		$"input buffer".start()
		
		
		velocity.y = jump
		state = "jumping"
		accel = 250
		$"coyota time".stop()
		# the jump happened so forget the buffered press
		
		aldready_in_air = true
			
			

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a", "d")
	if last_dir * direction == -1:
		pass
		# Disabled this check for instant reversal (QOL)
		#print("🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥")
		#if bool(accel) == true or not $"./last dir".is_stopped():
			#accel = 40
			#print("🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧")
		#else:
			#accel = 30
			#print("🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩")
	@warning_ignore("narrowing_conversion")
	last_dir = direction
	
	
	if direction:
		sprite.scale.x = direction
		@warning_ignore("narrowing_conversion")
		accel = move_toward(accel, const_speed, accel_speed)
		if is_on_floor():
			state = "walking"
		$"./last dir".start()
		velocity.x = direction * accel
	else:
		if $"./last dir".is_stopped():
			accel = 0
		velocity.x = move_toward(velocity.x, 0, const_speed)

	#print(accel)
	
	move_and_slide()
	$RayCast2D/PointLight2D.global_position = $RayCast2D.get_collision_point()
	$RayCast2D/PointLight2D.visible = $RayCast2D.is_colliding()
	# Animation, only plays if the animation exists and isnt already playing
	# so it doesnt restart from frame 0 every frame
	
	if state == "walking":
		
		if accel >= 200:
			sprite.play("running")
		else:
			sprite.play("walking")
	if not is_on_floor():
		if velocity.y >= 0:
			sprite.play("falling")
			state = "falling"
		else:
			sprite.play("jumping")
			state = "jumping"
			
	if is_on_floor() and not direction:
		if sprite.animation != "idle":
			state = "idle"
			sprite.play("idle")
			
		print("d")
	#
	update_animation_speed()
	print(sprite.speed_scale)
	print(state)
	print(sprite.animation)


func update_animation_speed():
	if sprite.animation == "walking":
		sprite.speed_scale = remap(accel, 0, 200, 0.5, 0.75)
	else:
		sprite.speed_scale = 1
