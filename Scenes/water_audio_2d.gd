extends AudioStreamPlayer2D

func _play_drop_audio() -> void:
		if not playing:
			play()
		else:
			pass
