extends CharacterBody2D

@export var commander: CharacterBody2D
@export var move_speed: float = 200.0
@export var follow_distance: float = 100.0 
@export var stop_distance: float = 60.0  

var is_following: bool = false

func _physics_process(_delta: float) -> void:
	if not commander:
		return

	var distance = global_position.distance_to(commander.global_position)

	if distance > follow_distance:
		is_following = true
	elif distance <= stop_distance:
		is_following = false

	if is_following:
		var direction = global_position.direction_to(commander.global_position)
		velocity = direction * move_speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	
