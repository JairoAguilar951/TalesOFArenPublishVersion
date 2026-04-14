extends CharacterBody2D

const SPEED = 150.0

var is_dead := false
var is_attacking := false
var damage_cooldown := false
var last_direction := Vector2.DOWN

@onready var anim = $AnimatedSprite2D
@onready var attack_box = get_node_or_null("AttackBox")



func _physics_process(delta):
	if is_dead:
		return

	_handle_movement()
	_handle_attack()
	move_and_slide()
	_update_animation()

# =========================
# MOVIMIENTO
# =========================
func _ready():
	if attack_box:
		attack_box.monitoring = false

func _handle_attack():
	if attack_box == null:
		return

	if Input.is_action_just_pressed("attack") and not is_attacking:
		is_attacking = true
		attack_box.monitoring = true

		if abs(last_direction.x) > abs(last_direction.y):
			anim.flip_h = last_direction.x < 0
			anim.play("attack_side")
		elif last_direction.y < 0:
			anim.play("attack_up")
		else:
			anim.play("attack_down")

		await anim.animation_finished

		attack_box.monitoring = false
		is_attacking = false

func _handle_movement():
	if is_attacking:
		velocity = Vector2.ZERO
		return

	var direction = Vector2.ZERO
	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	if direction != Vector2.ZERO:
		direction = direction.normalized()
		last_direction = direction

	velocity = direction * SPEED

	if attack_box:
		attack_box.position = last_direction * 20
	if Input.is_action_just_pressed("attack") and not is_attacking:
		is_attacking = true
		attack_box.monitoring = true

		# Elegir animación de ataque según dirección
		if abs(last_direction.x) > abs(last_direction.y):
			anim.flip_h = last_direction.x < 0
			anim.play("attack_side")
		elif last_direction.y < 0:
			anim.play("attack_up")
		else:
			anim.play("attack_down")

		await anim.animation_finished

		attack_box.monitoring = false
		is_attacking = false

# =========================
# ANIMACIONES
# =========================
func _update_animation():
	if is_attacking:
		return

	if velocity == Vector2.ZERO:
		anim.play("idle")
	elif velocity.y < 0:
		anim.play("walk_up")
	elif velocity.y > 0:
		anim.play("walk_down")
	elif velocity.x < 0:
		anim.flip_h = true
		anim.play("walk_side")
	elif velocity.x > 0:
		anim.flip_h = false
		anim.play("walk_side")

# =========================
# DAÑO AL ENEMIGO (AttackBox toca enemigo)
# =========================
func _on_attack_box_body_entered(body):
	if body.is_in_group("enemy"):
		body.take_damage()

# =========================
# DAÑO Y MUERTE
# =========================
func take_damage():
	if is_dead or damage_cooldown:
		return

	damage_cooldown = true

	modulate = Color.RED
	await get_tree().create_timer(0.2).timeout
	modulate = Color.WHITE

	GameManager.lose_life()

	if GameManager.lives <= 0:
		die()

	await get_tree().create_timer(0.8).timeout
	damage_cooldown = false

func die():
	is_dead = true
	await get_tree().create_timer(1.0).timeout
	GameManager.reset()
	get_tree().reload_current_scene()
