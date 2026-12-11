extends Node

func _init() -> void:
	EventBus.task_ready.connect(_on_task_ready)
	EventBus.task_complete.connect(_on_task_complete)


func _on_task_ready(task_def: TaskDef) -> void:
	assert(task_def)
	assert(not PuiModel.daily_tasks.has(task_def))
	assert(not PuiModel.complete_tasks.has(task_def))
	
	PuiModel.daily_tasks[task_def] = true
	EventBus.pui_updated.emit()


func _on_task_complete(task_def: TaskDef) -> void:
	assert(task_def)
	assert(PuiModel.daily_tasks.has(task_def))
	assert(not PuiModel.complete_tasks.has(task_def))
	
	PuiModel.complete_tasks[task_def] = true
	EventBus.pui_updated.emit()
