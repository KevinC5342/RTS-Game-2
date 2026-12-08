extends CharacterBody2D

@export var speed: float = 150.0
var target: Node2D = null

func _physics_process(_delta: float) -> void:
	if target != null:
		velocity = global_position.direction_to(target.global_position) * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()

func _on_vision_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("commander"):
		target = body

func _on_vision_area_body_exited(body: Node2D) -> void:
	if body == target:
		target = null
