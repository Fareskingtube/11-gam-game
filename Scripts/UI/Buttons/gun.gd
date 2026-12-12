extends Node2D

@export var bullet_scene: PackedScene
@onready var muzzle: = $Muzzle

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("shoot"):
		shoot()

func shoot() -> void:
	var bullet: Node2D = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_transform = muzzle.global_transform
	
	
