extends Sprite2D

@export var SPEED: float = 50
@export var WAIT_DURATION: Vector2 = Vector2(1, 3)

@onready var agent := $NavigationAgent2D as NavigationAgent2D


func _ready() -> void:
	#agent.target_position = position
	pass


func _physics_process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var pos_factory := ServiceLocator.global_mouse_position_factory
		var mouse_pos := pos_factory.call() as Vector2
		agent.target_position = mouse_pos
	var next_target := agent.get_next_path_position()
	#var direction = global_position.direction_to(next_target)
	global_position = global_position.move_toward(next_target, SPEED * delta)
	pass
