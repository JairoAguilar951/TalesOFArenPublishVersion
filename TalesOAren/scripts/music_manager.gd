extends Node

var music_player: AudioStreamPlayer
var current_music: String = ""

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)

func play_music(music_path: String, fade_in: bool = false):
	if current_music == music_path and music_player.playing:
		return
	
	current_music = music_path
	
	var stream = load(music_path)
	if stream:
		if fade_in:
			# Si quieres fade in, necesitarías un Tween
			music_player.volume_db = -80
			music_player.stream = stream
			music_player.play()
			var tween = create_tween()
			tween.tween_property(music_player, "volume_db", 0, 1.0)
		else:
			music_player.stream = stream
			music_player.play()

func stop_music():
	music_player.stop()
	current_music = ""

func set_volume(volume: float):
	music_player.volume_db = volume
