# music_manager.gd - Versión simplificada
extends Node

var music_player: AudioStreamPlayer
var current_track: String = ""

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	music_player.bus = "Music"
	music_player.volume_db = -10.0  # Volumen inicial fijo

func play_music(music_path: String):
	if current_track == music_path and music_player.playing:
		return
	
	current_track = music_path
	var music_file = load(music_path)
	
	if music_file:
		music_player.stream = music_file
		music_player.play()
	else:
		print("Error: No se pudo cargar la música en: ", music_path)

func stop_music():
	music_player.stop()
	current_track = ""

func set_volume(volume_linear: float):
	# volume_linear entre 0.0 y 1.0
	music_player.volume_db = linear_to_db(clamp(volume_linear, 0.0, 1.0))
