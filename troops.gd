@export var move_speed: float = 200.0
@export var follow_distance: float = 100.0
@export var stop_distance: float = 60.0

var commander: Node2D = null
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

# Connect your Troop's Area2D "body_entered" signal to this function
func _on_vision_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("commander"):
		commander = body
