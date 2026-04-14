extends CharacterBody2D

const SPEED = 60.0
const GRAVITY = 980.0
const POINTS = 100

var direction = 1
var is_dead := false

signal enemy_died

func _ready():
	pass

func _physics_process(delta):
	if is_dead:
		return
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	velocity.x = SPEED * direction
	$AnimatedSprite2D.flip_h = direction > 0
	$AnimatedSprite2D.play("walk")
	move_and_slide()
	if is_on_wall():
		direction *= -1
	_check_player_contact()

func _check_player_contact():
	var bodies = $Area2D.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("player") and not is_dead:
			body.take_damage()
			break

func take_damage():
	if is_dead:
		return
	is_dead = true
	emit_signal("enemy_died")
	GameManager.add_score(POINTS)
	await get_tree().create_timer(0.3).timeout
	queue_free()
