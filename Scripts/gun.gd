extends Node2D

@export var bullet_scene: PackedScene
@onready var muzzle: = $Muzzle
@onready var player = get_parent()

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("shoot"):
		shoot()

func shoot() -> void:
	var bullet: Node2D = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_transform = muzzle.global_transform
	
	var aim_dir : Vector2 = muzzle.global_transform.x.normalized()   # the way the gun points
	player.recoil(-aim_dir)                                # push the opposite way
