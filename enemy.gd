extends CharacterBody2D
@onready var terget=$"../TheCommander"
var speed=150

func _physics_process(delta):
	var direction=(terget.position-position).normalized()
	velocity=direction * speed
	move_and_slide()
