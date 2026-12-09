extends Node2D

signal finished
signal finished_and_left

enum State {
	IDLE,
	HIGHLIGHTED,
	IN_PROGRESS,
}

@export var IDLE_COLOR: Color
@export var HIGHLIGHT_COLOR: Color
@export var IN_PROGRESS_COLOR: Color
@export var FINISHED_COLOR: Color
@export var TEXT_IDLE_COLOR: Color
@export var TEXT_PRESENT_COLOR: Color
@export var DURATION: float = 1

var _state: State = State.IDLE
var _is_finished := false

var _timer: Timer:
	get:
		return $Timer

# finish -> task area stays finished
#	noop
# finish -> task area disappears, after the player exits the area (do i need this?)
#	exit_finished -> hide()
# finish -> task area resets when the player exits
#	exit_finished  -> reset()
# finish event, exit finished event

func reset() -> void:
	pass


func _ready():
	_process_state_update()
	#$TaskVisuals.border_color = IDLE_COLOR
	pass


func _physics_process(delta: float) -> void:
	$TaskVisuals.progress = inverse_lerp(DURATION, 0, $Timer.time_left)
	#_process_state_update()
	pass


func _process_state_update() -> void:
	if _is_finished:
		$TaskVisuals.border_color = FINISHED_COLOR
		$TaskVisuals.is_border_animated = false
		_timer.stop()
		$TaskVisuals.show_state = $TaskVisuals.Show.NONE
		return
	
	match _state:
		State.IDLE:
			$TaskVisuals.border_color = IDLE_COLOR
			$TaskVisuals.text_color = TEXT_IDLE_COLOR
			$TaskVisuals.show_state = $TaskVisuals.Show.LABEL
		State.HIGHLIGHTED:
			$TaskVisuals.border_color = HIGHLIGHT_COLOR
			$TaskVisuals.text_color = TEXT_PRESENT_COLOR
			$TaskVisuals.is_border_animated = false
			$TaskVisuals.show_state = $TaskVisuals.Show.LABEL
			if not _timer.is_stopped():
				_timer.stop()
		State.IN_PROGRESS:
			$TaskVisuals.border_color = IN_PROGRESS_COLOR
			$TaskVisuals.is_border_animated = true
			$TaskVisuals.show_state = $TaskVisuals.Show.PROGRESS
			if _timer.is_stopped():
				_timer.start(DURATION)
			if _timer.is_stopped():
				_is_finished = true
				#_state = State.FINISHED
		#State.FINISHED:
			#$TaskVisuals.border_color = FINISHED_COLOR
			#$TaskVisuals.is_border_animated = false
			#$TaskArea.visible = false
			#$HighlightArea.visible = false


func _on_highlight_area_area_entered(_area: Area2D) -> void:
	assert(_state == State.IDLE)
	_state = State.HIGHLIGHTED
	_process_state_update()


func _on_task_area_area_entered(_area: Area2D) -> void:
	assert(_state == State.HIGHLIGHTED)
	_state = State.IN_PROGRESS
	_process_state_update()


func _on_timer_timeout() -> void:
	assert(_state == State.IN_PROGRESS)
	_is_finished = true
	_process_state_update()


func _on_task_area_area_exited(_area: Area2D) -> void:
	assert(_state == State.IN_PROGRESS)
	_state = State.HIGHLIGHTED
	_process_state_update()


func _on_highlight_area_area_exited(_area: Area2D) -> void:
	assert(_state == State.HIGHLIGHTED)
	_state = State.IDLE
	_process_state_update()
