extends CharacterBody2D
const recoil_strength = 60
const SPEED = 500.0
const JUMP_VELOCITY = -600.0

var external_force: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	velocity = velocity + external_force

	move_and_slide()

	external_force = external_force * 0.9

func recoil(dir):
	var force = dir * recoil_strength
	external_force = force
	# or, to stack shots: external_force = external_force + force
