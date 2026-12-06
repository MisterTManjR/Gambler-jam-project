extends CharacterBody2D
var last_dir:int
var accel:int
var aldready_in_air:bool

const const_speed:int = 200
const jump:int = -350
const accel_speed = 15

func _ready() -> void:
	
	var coyota_timer := Timer.new()
	coyota_timer.name = "coyota time"
	coyota_timer.one_shot = true
	coyota_timer.wait_time = 0.1
	add_child(coyota_timer)
	
	var buffer_timer := Timer.new()
	buffer_timer.name = "input buffer"
	buffer_timer.one_shot = true
	buffer_timer.wait_time = 0.1
	add_child(buffer_timer)
	
	var dir_timer := Timer.new()
	dir_timer.name = "last dir"
	dir_timer.one_shot = true
	dir_timer.wait_time = 0.2
	add_child(dir_timer)
	
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	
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
		
		if is_on_floor() or not $"coyota time".is_stopped():
			velocity.y = jump
			accel = 250
			$"coyota time".stop()
			# the jump happened so forget the buffered press
			$"input buffer".stop()
			aldready_in_air = true
			
			

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a", "d")
	if bool(last_dir) == not direction:
		print("🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥🟥")
		if bool(accel) == true or not $"./last dir".is_stopped():
			accel = 60
			print("🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧")
		else:
			accel = 50
			print("🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩")
	@warning_ignore("narrowing_conversion")
	last_dir = direction
	
	
	if direction:
		@warning_ignore("narrowing_conversion")
		accel = move_toward(accel, const_speed, accel_speed)
		
		$"./last dir".start()
		velocity.x = direction * accel
	else:
		accel = 0
		velocity.x = move_toward(velocity.x, 0, const_speed)
	print(accel)

	move_and_slide()
	
	# Animation, only plays if the animation exists and isnt already playing
	# so it doesnt restart from frame 0 every frame
	if is_on_floor() and not direction:
		if $PlayerAnim.has_animation("Idle_Animation") and $PlayerAnim.current_animation != "Idle_Animation":
			$PlayerAnim.play("Idle_Animation")
	else:
		# placeholder, goes back to the default pose while moving or jumping
		if $PlayerAnim.has_animation("RESET") and $PlayerAnim.current_animation != "RESET":
			$PlayerAnim.play("RESET")
