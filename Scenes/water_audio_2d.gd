extends AudioStreamPlayer2D

func _play_drop_audio() -> void:
		if not playing:
			pitch_scale = randf_range(0.5,1.5)
			play()
		else:
			pass
