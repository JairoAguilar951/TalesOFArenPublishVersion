extends CharacterBody2D

@export var speed := 80.0
@export var health := 3

const POINTS = 100

var player: Node2D = null
var is_dead := false

signal enemy_killed

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var damage_area: Area2D = $Area2D

func _ready():
	player = get_tree().get_first_node_in_group("player")
	print("PLAYER ENCONTRADO:", player)


func _physics_process(_delta):
	if is_dead or player == null:
		print("SIN PLAYER")
		return

	var direction := global_position.direction_to(player.global_position)
	velocity = direction * speed

	move_and_slide()
	_update_animation(direction)
	_check_player_contact()

func _update_animation(direction: Vector2):
	# Elegir animación según dirección
	if abs(direction.x) > abs(direction.y):
		# Movimiento horizontal
		if direction.x > 0:
			anim.play("walk_right")
		else:
			anim.play("walk_left")
	else:
		# Movimiento vertical
		if direction.y > 0:
			anim.play("walk_down")
		else:
			anim.play("walk_up")

func _check_player_contact():
	var bodies = damage_area.get_overlapping_bodies()
	if bodies.size() > 0:
		print("BODIES:", bodies)
	for body in bodies:
		if body.is_in_group("player") and not is_dead:
			body.take_damage()
			break

func take_damage():
	if is_dead:
		return

	health -= 1

	modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	modulate = Color.WHITE

	if health <= 0:
		_die()

func _die():
	is_dead = true
	GameManager.add_score(POINTS)
	emit_signal("enemy_killed")
	await get_tree().create_timer(0.3).timeout
	queue_free()
