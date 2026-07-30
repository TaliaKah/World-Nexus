extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const MOUSE_SENSETIVITY = 0.1 

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			rotation_degrees.x -= event.relative.y * MOUSE_SENSETIVITY
			rotation_degrees.y -= event.relative.x * MOUSE_SENSETIVITY
			rotation_degrees.x = clamp(rotation_degrees.x, -90.0, 90.0)

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("player_left", "player_right", "player_forward", "player_back").normalized()
	var direction := self.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)
	if is_on_floor():
		if Input.is_action_just_pressed("player_jump"):
			self.velocity.y = JUMP_VELOCITY
		self.velocity.x = direction.x * SPEED
		self.velocity.z = direction.z * SPEED
	else:
		self.velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * delta

	move_and_slide()
