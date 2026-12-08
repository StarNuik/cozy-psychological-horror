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
var _timer: Timer

var _outline_color: Color:
	get:
		return $TaskAreaOutline.modulate
	set(val):
		$TaskAreaOutline.modulate = val


func _physics_process(delta: float) -> void:
	match _state:
		State.IDLE:
			_outline_color = IDLE_COLOR
		State.HIGHLIGHTED:
			_outline_color = HIGHLIGHT_COLOR
		State.IN_PROGRESS:
			_outline_color = IN_PROGRESS_COLOR
			if not _timer:
				_timer = Timer.new()
				add_child(_timer)
				_timer.start(DURATION)
				_timer.one_shot = true
			if _timer.is_stopped():
				_state = State.FINISHED
				remove_child(_timer)
				_timer.queue_free()
				_timer = null
		State.FINISHED:
			_outline_color = FINISHED_COLOR


func _on_highlight_area_area_entered(area: Area2D) -> void:
	assert(_state == State.IDLE)
	_state = State.HIGHLIGHTED
	pass


func _on_task_area_area_entered(area: Area2D) -> void:
	assert(_state == State.HIGHLIGHTED)
	_state = State.IN_PROGRESS
	pass


func _on_task_area_area_exited(area: Area2D) -> void:
	assert(_state == State.IN_PROGRESS or _state == State.FINISHED)
	_state = State.HIGHLIGHTED
	pass


func _on_highlight_area_area_exited(area: Area2D) -> void:
	assert(_state == State.HIGHLIGHTED)
	_state = State.IDLE
	pass
