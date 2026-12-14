extends CharacterBody2D
##this is the script of the player [br]
##checkpoint_pos is now on the autoload
## @tutorial(how enums works):             https://victorkarp.com/how-to-use-enums-in-the-godot-engine/
## @tutorial(how document works):          https://docs.godotengine.org/en/latest/tutorials/scripting/gdscript/gdscript_documentation_comments.html#documenting-a-script
var checkpoint_pos: Vector2
var aldready_dash:bool = false
var gravity_velocity = Vector2(0,-1)
var last_dir:int ##the dir of the last frame
var last_last_dir ##an dir that only change when the direction change and is the same between frames
var accel:int ##the change to velocity in horizontal movement
var aldready_in_air:bool ##if is in air =true else =false
enum states {IDLE, JUMPING, WALKING, DASHING, FALLING, DIE}## the posible states are: IDLE, JUMPING, WALKING, DASHING, FALLING,DIE
##the actual state of the character the state could be idle, jumping, walking, dashing, falling, die[br][br]
## for ACCESING the actual state use: "states.keys()[state]"[br]for use it for an EVALUATION use: "state == states.{PUT_HERE_THE_STATE}"[br]for CHANGE it use: "state = states.{PUT_HERE_THE_STATE}"
var state = states.IDLE 
var aldready_jumped = false##count for the doble jump
var dash_legth:int = 5 ## the speed of the dash
var dash_dir:int ##the final position of the dash
var can_move:bool = true## if it is false the character can't move
var dash_cancel: bool = false##for dash-jump cancel mechanism
const const_speed:int = 200## the maxium speed
const jump:int = -350##the jump force
const accel_speed:int = 4##the speed of the accel
var was_in_inf_zone = false
var was_in_grav_zone = false
var in_gravity_zone: bool = false
var upward_force: float = 980.0
@onready var grav_ind = $"../GravInd"
@onready var inf_jump_ind = $"../InfJumpInd"
@onready var sprite:AnimatedSprite2D = $AnimatedSprite2D##the sprite node

func _ready() -> void:
	
	Engine.time_scale = 1
	Autoload.checkpoint_pos = global_position ##set checkpoint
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
	
	
	##print("======================================")
	dash_cancel = false
#region of jump
	##print( can_move)
	##print(state == states.DASHING)
	if  can_move:
		#if in_gravity_zone:
			#velocity.y -= upward_force * delta
		#else:
		
		gravity_velocity.x += get_gravity().x * delta
		if not gravity_velocity.x < 1 or not gravity_velocity.x > -1:
			gravity_velocity.x = move_toward(gravity_velocity.x,0.0,2)
		velocity.y += get_gravity().y * delta
		print(gravity_velocity)
		##print(345555)
		if not is_on_floor():
			
			if not aldready_in_air:
					aldready_in_air = true
			
		else:
			aldready_dash = false
			$"coyota time".start()
			aldready_jumped = false
			aldready_in_air = false
			if not $"input buffer".is_stopped():
				velocity.y = jump
				
				# the jump happened so forget the buffered press
				$"coyota time".stop()
				$"input buffer".stop()
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():##extra check
			$"input buffer".start()
		elif  Input.is_action_just_pressed("jump")  and (not $"coyota time".is_stopped() or $"Area of detect infinite jump".has_overlapping_areas()):
			velocity.y = jump
			$"coyota time".stop()
			$"input buffer".stop()
			velocity.y = jump
			state = states.JUMPING
			accel = 250
		
		elif Input.is_action_just_pressed("jump") and not aldready_jumped and $"coyota time".is_stopped():
			velocity.y = jump
			$"coyota time".stop()
			aldready_jumped =true
			$"input buffer".stop()
			velocity.y = jump
			state = states.JUMPING
			accel = 250
			$"coyota time".stop()
		# the jump happened so forget the buffered press
	
			aldready_in_air = true
	
#endregion
#region direction
	var direction := Input.get_axis("a", "d")##the direction of the input a and d
	if last_dir * direction == -1:
		$"last dir".stop()
		$"last dir".start()
		# Disabled this check for instant reversal (QOL)
		if bool(accel) == true or $"./last dir".is_stopped():
			accel = 60
			
			#print("🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧🟧")
		#else:
			#accel = 30
			#print("🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩")
	@warning_ignore("narrowing_conversion")
	last_dir = direction
#endregion
#region of dash
	#dash_particles_counter -= 1
	#if dash_particles_counter <= 1:
		#$GPUParticles2D.emitting = false
	if Input.is_action_just_pressed("dash") and $"dash coldown".is_stopped() and direction and can_move:
		dash(direction)
	if state == states.DASHING:
		#velocity.y = 0
		velocity.x = dash_dir
		@warning_ignore("narrowing_conversion")
		dash_dir -= 100 * delta
	#dash_dir =  global_position.x * direction * 100
	#print(dash_dir)
	#print(can_move)
	if state == states.DASHING and Input.is_action_just_pressed("jump") and not aldready_dash:##dash cancellation by jumping (QOL)
		dash_cancel = true
		aldready_dash =  true
		$"dash timer".stop()
		can_move = true
		state = states.JUMPING
		velocity.y = jump
#endregion
#region horizontal move region
	if can_move and not dash_cancel:##extracheck
		if direction:
			sprite.scale.x = direction
			@warning_ignore("narrowing_conversion")
			accel = move_toward(accel, const_speed, accel_speed)
			if is_on_floor():
				state = states.WALKING
			$"./last dir".start()
			velocity.x = direction * accel
		else:
			if $"./last dir".is_stopped():
				accel = 0
			velocity.x = move_toward(velocity.x, 0, const_speed)
	
	var is_in_inf_zone = $"Area of detect infinite jump".has_overlapping_areas()
	if is_in_inf_zone != was_in_inf_zone:
		if is_in_inf_zone:
			inf_jump_ind.fade_ind(1.0)
		else:
			inf_jump_ind.fade_ind(0.0)
		was_in_inf_zone = is_in_inf_zone
	if in_gravity_zone != was_in_grav_zone:
		if in_gravity_zone:
			grav_ind.fade_ind(1.0)
		else:
			grav_ind.fade_ind(0.0)
		was_in_grav_zone = in_gravity_zone
#endregion
#region animations
	# Animation, only plays if the animation exists and isnt already playing
	# so it doesnt restart from frame 0 every frame
	$RayCast2D/PointLight2D.global_position = $RayCast2D.get_collision_point()
	$RayCast2D/PointLight2D.visible = $RayCast2D.is_colliding()
	##print(states.keys()[state], is_on_floor(), velocity.y)
	if state == states.DASHING:
		sprite.play("dashing")
	
	
	if can_move:
		
		
	
		if state == states.WALKING and is_on_floor():
			
			if accel >= 200:
				sprite.play("running")
			else:
				sprite.play("walking")
		elif not is_on_floor():
			if velocity.y >= 0:
				sprite.play("falling")
				state = states.FALLING
			else:
				sprite.play("jumping")
				state = states.JUMPING
		if is_on_floor() and not direction and state != states.DASHING:##fix a bug where when u press a nd d at the same time when dashing, it bugs.
			if sprite.animation != "idle":
				state = states.IDLE
				sprite.play("idle")
		update_animation_speed()
	
#endregion
	velocity.x += gravity_velocity.x
	move_and_slide()


func _process(delta: float) -> void:
	
	pass
func update_animation_speed():## changes the speed of the walking & dashing animation based on the accel
	if sprite.animation == "walking":
		sprite.speed_scale = remap(accel, 0, 200, 0.5, 0.75)
	elif sprite.animation == "dashing":
		sprite.speed_scale = 2.5
	elif sprite.animation == "running":
		sprite.speed_scale = 2
	else:
		sprite.speed_scale = 1

func dash(direction):##makes the first steps of the dash, note that don't move the character
	velocity = Vector2.ZERO
	%"dash timer".start( )
	$"dash coldown".start()
	dash_dir =  direction * 300
	state = states.DASHING
	can_move = false

	$GPUParticles2D.restart()
	$GPUParticles2D.emitting = true
	$GPUParticles2D2.restart()
	$GPUParticles2D2.emitting = true
	#$GPUParticles2D.queue_redraw()
	sprite.scale.x = direction
	$GPUParticles2D.scale.x = -direction
	

func _on_dash_timer_timeout() -> void:
	if not state == states.DIE:
		state = states.IDLE
		can_move = true

func death():
	
	state = states.DIE
	can_move = false
	sprite.play("death")
	sprite.speed_scale = 1
	$AnimationPlayer.stop()
	$AnimationPlayer.play("death")
	velocity = Vector2.ZERO


func restart_from_checkpoint():
	can_move = true
	global_position = Autoload.checkpoint_pos
	velocity = Vector2.ZERO
