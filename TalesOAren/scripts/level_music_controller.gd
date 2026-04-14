extends Node

@export var level_music_path: String = "res://Musica/Soundtrack/Isometrico2.mp3"
@export var auto_play: bool = true

func _ready():
	if auto_play:
		play_level_music()

func play_level_music():
	if has_node("/root/music_manager"):
		var music_manager = get_node("/root/music_manager")
		music_manager.play_music(level_music_path)
	else:
		print("Error: No se encontró el MusicManager")
