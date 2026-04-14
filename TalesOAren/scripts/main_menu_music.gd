# main_menu_music.gd - Adjuntar a un nodo en la escena inicial
extends Node

@export var main_menu_music: String = "res://Musica/Soundtrack/MainMenu.mp3"
@export var fade_in_time: float = 2.0

func _ready():
	play_main_menu_music()

func play_main_menu_music():
	if has_node("/root/music_manager"):
		var music_manager = get_node("/root/music_manager")
		music_manager.play_music(main_menu_music, fade_in_time)
