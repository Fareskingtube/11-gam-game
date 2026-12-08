extends Sprite2D

@onready var main = get_tree().get_root().get_node("Main")
@onready var bullet = load("res://Scenes/bullet.tscn")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		shoot()


func shoot() -> void:
	var instance = bullet.instantiate()
	instance.dir = rotation
	instance.spawnpos = global_position
	instance.spawnrot = rotation
	get_tree().current_scene.add_child.call_deferred(instance)
