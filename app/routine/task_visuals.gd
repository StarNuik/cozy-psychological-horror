extends Node2D


var border_color: Color:
	set(val):
		$BorderSprite.modulate = val


var text_color: Color:
	set(val):
		$Label.modulate = val


var progress: float:
	set(val):
		var frames := $ProgressSprite.sprite_frames as SpriteFrames
		var f_count := frames.get_frame_count("default")
		var f_idx := roundi(lerp(0, f_count - 1, val))
		$ProgressSprite.frame = f_idx


var is_border_animated: bool:
	set(val):
		if val:
			$BorderSprite.play()
		else:
			$BorderSprite.stop()


var text: String:
	set(val):
		$Label.text = val

enum Show {
	NONE,
	LABEL,
	PROGRESS,
}

#var _state := Show.NONE

var show_state: Show:
	set(val):
		assert(Show.values().has(val))
		$Label.visible = val == Show.LABEL
		$ProgressSprite.visible = val == Show.PROGRESS
