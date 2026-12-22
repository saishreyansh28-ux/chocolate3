extends CharacterBody3D

@export var speed := 5.0
@export var hop_force := 4.5
@export var mouse_sens := 0.003
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var arm := SpringArm3D.new()

func _ready():
	add_to_group("player")

	arm.top_level = true          # camera doesn't spin with the rabbit
	arm.spring_length = 5.0       # distance behind the rabbit
	arm.rotation.x = -0.4         # look slightly down
	arm.add_excluded_object(get_rid())
	add_child(arm)

	var cam := Camera3D.new()
	arm.add_child(cam)
	cam.make_current()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		arm.rotation.y -= event.relative.x * mouse_sens
		arm.rotation.x = clamp(arm.rotation.x - event.relative.y * mouse_sens, -1.2, 0.3)
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE   # Esc frees the mouse

func _physics_process(delta):
	var x = float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A))
	var z = float(Input.is_physical_key_pressed(KEY_S)) - float(Input.is_physical_key_pressed(KEY_W))
	var dir = Vector3(x, 0, z).rotated(Vector3.UP, arm.rotation.y).normalized()

	velocity.x = dir.x * speed
	velocity.z = dir.z * speed

	if not is_on_floor():
		velocity.y -= gravity * delta
	elif dir != Vector3.ZERO or Input.is_physical_key_pressed(KEY_SPACE):
		velocity.y = hop_force

	if dir != Vector3.ZERO:
		rotation.y = lerp_angle(rotation.y, atan2(-dir.x, -dir.z), 10.0 * delta)

	move_and_slide()
	arm.global_position = global_position + Vector3.UP
