extends Node2D

enum State {
	IDLE,
	HIGHLIGHTED,
	IN_PROGRESS,
	FINISHED,
}

@export var IDLE_COLOR: Color
@export var HIGHLIGHT_COLOR: Color
@export var IN_PROGRESS_COLOR: Color
@export var FINISHED_COLOR: Color
@export var DURATION: float = 1

var _state: State = State.IDLE

var _outline_color: Color:
	set(val):
		$AnimatedSprite2D.modulate = val

var _timer: Timer:
	get:
		return $Timer

var _is_animating: bool:
	set(val):
		if val:
			$AnimatedSprite2D.play()
		else:
			$AnimatedSprite2D.stop()

func _ready():
	_outline_color = IDLE_COLOR
	pass

#func _physics_process(delta: float) -> void:
	#match _state:
		#State.IN_PROGRESS:
			#_outline_color = IN_PROGRESS_COLOR
			#if not _timer:
				#_timer.start(DURATION)
			#if _timer.is_stopped():
				#_state = State.FINISHED
		#State.FINISHED:
			#_outline_color = FINISHED_COLOR


func _on_highlight_area_area_entered(area: Area2D) -> void:
	_outline_color = HIGHLIGHT_COLOR
	pass


func _on_task_area_area_entered(area: Area2D) -> void:
	_outline_color = IN_PROGRESS_COLOR
	_is_animating = true
	_timer.start(DURATION)
	pass


func _on_timer_timeout() -> void:
	_outline_color = FINISHED_COLOR
	_is_animating = false
	pass


func _on_task_area_area_exited(area: Area2D) -> void:
	_timer.stop()
	_is_animating = false
	_outline_color = HIGHLIGHT_COLOR
	pass


func _on_highlight_area_area_exited(area: Area2D) -> void:
	_outline_color = IDLE_COLOR
	pass
