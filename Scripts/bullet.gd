extends Area2D

@export var SPEED = 1000
 
var dir: float
var spawnpos: Vector2
var spawnrot: float

func _physics_process(delta: float) -> void:
	position += transform.x * SPEED * delta
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(1.5).timeout.connect(queue_free)

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("hit"):
		body.hit()
	queue_free()
