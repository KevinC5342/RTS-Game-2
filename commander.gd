extends CharacterBody2D


const speed = 100
var dir : Vector2

func _physics_process(_delta: float) -> void:
	var input_dir := Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * speed
	move_and_slide()


func _unhandled_input(_event: InputEvent):
	dir.x = Input.get_axis("ui_left", "ui_right")
	dir.y = Input.get_axis("ui_up", "ui_down")
	dir = dir.normalized()
