extends CharacterBody2D

@export var speed: float = 220.0
@export var follow_distance: float = 80.0
@export var separation_radius: float = 40.0

var commander: Node2D

func _ready() -> void:
	commander = get_tree().get_first_node_in_group("commander")

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(commander):
		return

	var to_commander := commander.global_position - global_position
	var distance := to_commander.length()
	var move_velocity := Vector2.ZERO

	if distance > follow_distance:
		move_velocity = to_commander.normalized() * speed

	var separation := Vector2.ZERO
	for ally in get_tree().get_nodes_in_group("troops"):
		if ally != self:
			var push_dir := global_position - ally.global_position
			var dist := push_dir.length()
			if dist > 0 and dist < separation_radius:
				separation += push_dir.normalized() * (separation_radius - dist)

	velocity = move_velocity + (separation * 4.0)
	move_and_slide()
