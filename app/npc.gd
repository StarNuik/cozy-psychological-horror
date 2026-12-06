extends Sprite2D


@export var BARK_STRING: String = "Hi!"
@export var BARK_DURATION: float = 5

var _timer: SceneTreeTimer

func _on_area_2d_area_entered(area: Area2D) -> void:
	if _timer:
		_timer = null
	$VBoxContainer.visible = true
	$VBoxContainer/PanelContainer/MarginContainer/Label.text = BARK_STRING
	_timer = get_tree().create_timer(BARK_DURATION)
	_timer.timeout.connect(_hide_bark)


func _hide_bark() -> void:
	$VBoxContainer.visible = false
	_timer = null
