# global_music_config.gd - Autoload adicional
extends Node

const MUSIC_PATHS = {
	"main_menu": "res://Musica/Soundtrack/Isometrico.mp3",
	"nivel_1": "res://Musica/Soundtrack/Isometrico2.mp3",
	"nivel_2": "res://Musica/Soundtrack/Nivel2.mp3",
	"nivel_3": "res://Musica/Soundtrack/Nivel3.mp3",
	"nivel_4": "res://Musica/Soundtrack/Nivel4.mp3",
	"boss": "res://Musica/Soundtrack/Boss.mp3"
}

static func get_music_for_level(level_name: String) -> String:
	return MUSIC_PATHS.get(level_name, MUSIC_PATHS["main_menu"])

func change_music_for_scene(scene_path: String):
	var music_path = MUSIC_PATHS["main_menu"]  # Default
	
	if "NIVEL1" in scene_path:
		music_path = MUSIC_PATHS["nivel_1"]
	elif "NIVEL2" in scene_path:
		music_path = MUSIC_PATHS["nivel_2"]
	elif "NIVEL3" in scene_path:
		music_path = MUSIC_PATHS["nivel_3"]
	elif "NIVEL4" in scene_path:
		music_path = MUSIC_PATHS["nivel_4"]
	
	if has_node("/root/music_manager"):
		get_node("/root/music_manager").play_music(music_path)
