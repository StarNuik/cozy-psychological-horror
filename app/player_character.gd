extends CharacterBody2D


@export var SPEED: float = 300.0


func _ready() -> void:
	var camera := $Camera2D
	ServiceLocator.global_mouse_position_factory = func():
		return camera.get_global_mouse_position()


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("pc_left", "pc_right", "pc_up", "pc_down", 0.2)
	if direction:
		velocity = direction * SPEED
	else:
		velocity = Vector2.ZERO

	move_and_slide()
