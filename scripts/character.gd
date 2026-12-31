class_name Character extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 9.0
const GRAVITY_MULTIPLIER = 2.0

@export var pivot: Node3D
@export var camera: Camera3D
@export var animation_tree: AnimationTree
@export var sensitivity: float = 0.5
@export var blend_speed: float = 15

var run_value: float = 0
var reload_value: float = 0


func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())


func _ready() -> void:
	camera.current = is_multiplayer_authority()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sensitivity))
		pivot.rotate_x(deg_to_rad(-event.relative.y * sensitivity))
		pivot.rotation.x = clamp(pivot.rotation.x, deg_to_rad(-90), deg_to_rad(45))
	elif Input.is_action_just_pressed("pause"):
		pass
	elif Input.is_action_just_pressed("shoot"):
		animation_tree["parameters/Shoot/request"] = AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta * GRAVITY_MULTIPLIER

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		animation_tree["parameters/Run/blend_amount"] = lerpf(animation_tree["parameters/Run/blend_amount"], 1, blend_speed * delta)
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		animation_tree["parameters/Run/blend_amount"] = lerpf(animation_tree["parameters/Run/blend_amount"], 0, blend_speed * delta)
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
