extends CharacterBody2D

@export var speed: float = 250.0
@export var troop_scene: PackedScene

func _physics_process(_delta: float) -> void:
	var input_dir := Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * speed
	move_and_slide()
