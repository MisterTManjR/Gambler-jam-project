extends CharacterBody2D
var last_dir:int
var accel:int
var aldready_in_air:bool

const const_speed:int = 200
const jump:int = -350
const accel_speed = 3

func _ready() -> void:
	Engine.time_scale = 0.5
	
	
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
	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		$"input buffer".start()
		
		if is_on_floor() or not $"coyota time".is_stopped():
			velocity.y = jump
			accel = 250
			$"coyota time".stop()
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
