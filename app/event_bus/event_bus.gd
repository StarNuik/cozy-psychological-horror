extends Node

signal task_ready(def: TaskDef)
signal task_complete(def: TaskDef)
signal pui_updated


#var _listeners: Dictionary[String, Array] = {}
#
#
##TODO
#func pub(e: AnyEvent) -> void:
	#assert(e)
	#
	#var row := _event_listeners(e)
	#for listener: Callable in row:
		#listener.call(e)
	#pass
#
#
##TODO
#func sub(e: AnyEvent, listener: Callable) -> void:
	#assert(e and listener)
	#
	#var row := _event_listeners(e)
	#row.append(listener)
#
#
#func _event_listeners(e: AnyEvent) -> Array[Callable]:
	#var key := _event_key(e)
	#var row := _listeners[key] as Array[Callable]
	#return row
#
#
#func _event_key(e: AnyEvent) -> String:
	#var key := e.get_script().get_global_name() as String
	#return key
