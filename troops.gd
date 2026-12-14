
extends CharacterBody2D

@export var commander: CharacterBody2D
@export var move_speed: float = 200.0
@export var follow_distance: float = 100.0
@export var stop_distance: float = 60.0

var is_following: bool = false
var target_monster: CharacterBody2D = null

func _physics_process(_delta: float) -> void:
	if is_instance_valid(target_monster):
		var direction = global_position.direction_to(target_monster.global_position)
		velocity = direction * move_speed
		move_and_slide()
		return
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

func set_attack_target(monster: CharacterBody2D) -> void:
	target_monster = monster
