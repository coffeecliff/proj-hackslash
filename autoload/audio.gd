extends Node
## Efeitos sonoros. Toda reprodução varia o tom em ±5% para o mesmo som não cansar.

const PITCH_VARIATION := 0.05


func play(stream: AudioStream, volume_db := 0.0, pitch := 1.0) -> void:
	if stream == null:
		return
	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.bus = &"Efeitos"
	player.volume_db = volume_db
	player.pitch_scale = pitch * randf_range(1.0 - PITCH_VARIATION, 1.0 + PITCH_VARIATION)
	player.finished.connect(player.queue_free)
	add_child(player)
	player.play()
