extends AudioStreamPlayer

func fade_in(resource: AudioStream = null, duration: float = 2) -> void:
	if resource != null:
		stream = resource
	play()
	create_tween().tween_property(self, "volume_db", 0, duration).from(-70)

func fade_out(duration: float = 2) -> void:
	create_tween().tween_property(self, "volume_db", -70, duration)

func abrupt_in(resource: AudioStream = null) -> void:
	if resource != null:
		stream = resource
	play()
	volume_db = 0

func abrupt_out() -> void:
	volume_db = -70
