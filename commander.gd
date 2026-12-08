extends CharacterBody2D

@export var speed: float = 250.0

func _physics_process(_delta: float) -> void:
	var input_dir := Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * speed
	move_and_slide()
	
@export var troop_scene: PackedScene

func spawn_troop() -> void:
	var new_troop = troop_scene.instantiate()
	new_troop.commander = self 
	new_troop.global_position = global_position + Vector2(-50, 0)
	get_parent().add_child(new_troop)
