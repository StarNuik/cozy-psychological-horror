extends Label


func _init() -> void:
	EventBus.pui_updated.connect(_on_pui_updated)


func _on_pui_updated() -> void:
	var str := "Daily tasks:\n"
	for task in PuiModel.daily_tasks:
		var prefix := "[ ] - "
		if PuiModel.complete_tasks.has(task):
			prefix = "[X] - "
		
		var task_name := task.NAME
		str += prefix + task_name + "\n"
	text = str
