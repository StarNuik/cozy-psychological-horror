extends Sprite2D

@export var TASK_DEF: TaskDef

func _ready() -> void:
	assert(TASK_DEF)
	#assert(not Model.daily_tasks.has(TASK_DEF))
	#assert(not Model.complete_tasks.has(TASK_DEF))
	
	#Model.daily_tasks[TASK_DEF] = true
	EventBus.task_ready.emit(TASK_DEF)

func _on_task_finished() -> void:
	$Task.queue_free()
	#Model.complete_tasks[TASK_DEF] = true
	EventBus.task_complete.emit(TASK_DEF)
	pass
