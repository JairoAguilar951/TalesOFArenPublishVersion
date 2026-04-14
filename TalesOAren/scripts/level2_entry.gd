extends Area2D

@export var target_scene: String = "res://NIVELES/NIVEL3.tscn"
@export var level_music_path: String = "res://Musica/Soundtrack/Nivel2.mp3"
@export var transition_time: float = 1.0
@export var level_name: String = "Nivel 2"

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

	await get_tree().create_timer(0.3).timeout

	if not ResourceLoader.exists(target_scene):
		push_error("La escena no existe: " + target_scene)
		return

	get_tree().change_scene_to_file(target_scene)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true
		prompt.visible = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false
		prompt.visible = false
