# level4_entry.gd - Entrada al Nivel 4
extends Area2D

@export var target_scene: String = "res://NIVELES/NIVEL4.tscn"
@export var level_music_path: String = "res://Musica/Ambiente/Nivel4.mp3"
@export var transition_time: float = 1.0
@export var level_name: String = "Nivel 4"

var player_inside := false

@onready var prompt = $EntryPrompt

func _ready():
	prompt.visible = false
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	print("✓ ", level_name, " configurado → ", target_scene)

func _process(_delta):
	if player_inside and Input.is_action_just_pressed("ui_accept"):
		enter_level()

func enter_level():
	print("Entrando a: ", level_name)
	
	if has_node("/root/music_manager"):
		var music_manager = get_node("/root/music_manager")
		music_manager.play_music(level_music_path, transition_time)
	else:
		print("MusicManager no encontrado")
	
	await get_tree().create_timer(0.3).timeout
	
	if not FileAccess.file_exists(target_scene):
		print("Error: La escena no existe: ", target_scene)
		return
	
	get_tree().change_scene_to_file(target_scene)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true
		prompt.visible = true
		print("Jugador en entrada: ", level_name)

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false
		prompt.visible = false
