extends Node

# =========================
# CONFIGURACIÓN
# =========================
@export var enemy_scene: PackedScene
@onready var hud := $"../CanvasLayer"
# =========================
# OLEADAS
# [cantidad, velocidad, vida, delay entre spawns]
# =========================
var waves := [
	{"count": 3,  "speed": 80,  "health": 1, "delay": 2.0},
	{"count": 5,  "speed": 100, "health": 2, "delay": 1.5},
	{"count": 7,  "speed": 120, "health": 2, "delay": 1.2},
	{"count": 10, "speed": 140, "health": 3, "delay": 1.0},
	{"count": 12, "speed": 160, "health": 3, "delay": 0.7},
]

# =========================
# ESTADO
# =========================
var current_wave := 0
var enemies_alive := 0
var enemies_spawned := 0
var enemies_to_spawn := 0

# =========================
# NODOS
# =========================
@onready var spawn_points := $"../SpawnPoints"

# =========================
# INICIO
# =========================
func _ready():
	await get_tree().create_timer(2.0).timeout
	_start_next_wave()

# =========================
# OLEADAS
# =========================
func _start_next_wave():
	if current_wave >= waves.size():
		_level_complete()
		return

	var wave = waves[current_wave]
	enemies_to_spawn = wave["count"]
	enemies_spawned = 0
	enemies_alive = 0

	print("=== OLEADA ", current_wave + 1, " ===")
	# Actualizar HUD
	if hud:
		hud.update_wave(current_wave + 1, waves.size())
	_spawn_loop(wave)

func _spawn_loop(wave: Dictionary):
	while enemies_spawned < enemies_to_spawn:
		_spawn_enemy(wave)
		enemies_spawned += 1

		await get_tree().create_timer(wave["delay"]).timeout

		if not is_inside_tree():
			return

func _spawn_enemy(wave: Dictionary):
	# Elegir punto aleatorio
	var points = spawn_points.get_children()
	var pos = points[randi() % points.size()].global_position

	# Crear enemigo
	var enemy = enemy_scene.instantiate()
	enemy.speed = wave["speed"]
	enemy.health = wave["health"]
	enemy.global_position = pos

	# Conectar muerte
	enemy.enemy_killed.connect(_on_enemy_killed)

	# Agregar al nivel
	get_parent().add_child(enemy)
	enemies_alive += 1

# =========================
# MUERTE DE ENEMIGO
# =========================
func _on_enemy_killed():
	enemies_alive -= 1
	print("Quedan:", enemies_alive)

	if enemies_alive <= 0 and enemies_spawned >= enemies_to_spawn:
		current_wave += 1

		if current_wave >= waves.size():
			_level_complete()
		else:
			print("Siguiente oleada en 3s...")
			await get_tree().create_timer(3.0).timeout
			_start_next_wave()

# =========================
# FIN DEL NIVEL
# =========================
func _level_complete():
	print("=== NIVEL COMPLETO ===")
	await get_tree().create_timer(2.0).timeout
	get_tree().change_scene_to_file("res://NIVELES/MapaInicial.tscn")
