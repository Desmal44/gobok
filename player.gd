extends CharacterBody2D

@onready var piss = preload("res://piss.tscn")

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var can_shoot: bool = true

func _physics_process(delta: float) -> void:
	shoot_piss()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("go_left", "go_right",)
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func shoot_piss():
	var player_position = get_position_delta()
	if can_shoot:
		if Input.is_action_just_pressed("shoot_piss"):
			var piss_instance = piss.instantiate()
			add_child(piss_instance)
			piss_instance.set_position(player_position)
			can_shoot = false
			await get_tree().create_timer(0.2).timeout
			can_shoot = true
