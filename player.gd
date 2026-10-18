extends CharacterBody3D

const SPEED = 5.0
const JUMP = 4.5
const SENS = 0.003

@onready var cam = $Camera3D

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * SENS)
		cam.rotate_x(-event.relative.y * SENS)
		cam.rotation.x = clamp(cam.rotation.x, -1.5, 1.5)
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif Input.is_key_pressed(KEY_SPACE):
		velocity.y = JUMP
	var d = Vector2.ZERO
	if Input.is_key_pressed(KEY_W): d.y -= 1
	if Input.is_key_pressed(KEY_S): d.y += 1
	if Input.is_key_pressed(KEY_A): d.x -= 1
	if Input.is_key_pressed(KEY_D): d.x += 1
	var dir = (transform.basis * Vector3(d.x, 0, d.y)).normalized()
	velocity.x = dir.x * SPEED
	velocity.z = dir.z * SPEED
	move_and_slide()
