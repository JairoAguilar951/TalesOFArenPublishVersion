extends CharacterBody2D

# =========================
# CONFIGURACIÓN POR NIVEL
# =========================
@export var speed := 200.0
@export var jump_velocity := -400.0
@export var gravity := 980.0

# =========================
# ESTADOS
# =========================
var is_dead := false
var is_attacking := false
var damage_cooldown := false

# =========================
# SEÑALES
# =========================
signal player_died
signal attack_performed

# =========================
# NODOS
# =========================
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_box: Area2D = $AttackBox

# =========================
# READY
# =========================
func _ready():
	attack_box.monitoring = false

# =========================
# PHYSICS PROCESS
# =========================
func _physics_process(delta):
	if is_dead:
		return

	_apply_gravity(delta)
	_handle_movement()
	_handle_jump()
	_handle_attack()

	move_and_slide()
	_update_animation()

# =========================
# MOVIMIENTO
# =========================
func _apply_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

func _handle_movement():
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		velocity.x = direction * speed
		anim.flip_h = direction < 0
		attack_box.scale.x = direction
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

func _handle_jump():
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

# =========================
# ATAQUE
# =========================
func _handle_attack():
	if Input.is_action_just_pressed("attack") and not is_attacking:
		is_attacking = true
		emit_signal("attack_performed")
		anim.play("attack")
		attack_box.monitoring = true

		await anim.animation_finished

		attack_box.monitoring = false
		is_attacking = false

func _on_attack_box_body_entered(body):
	print("AttackBox tocó:", body.name)
	if body.is_in_group("enemy"):
		body.take_damage()

# =========================
# ANIMACIONES
# =========================
func _update_animation():
	if is_attacking:
		return

	if not is_on_floor():
		anim.play("jump")
	elif abs(velocity.x) > 1:
		anim.play("run")
	else:
		anim.play("idle")

# =========================
# DAÑO / MUERTE
# =========================
func take_damage():
	if is_dead or damage_cooldown:
		return

	damage_cooldown = true
	GameManager.lose_life()

	if GameManager.lives <= 0:
		die()

	await get_tree().create_timer(1.0).timeout
	damage_cooldown = false

func die():
	is_dead = true
	emit_signal("player_died")
	await get_tree().create_timer(1.0).timeout
	GameManager.reset()
	get_tree().reload_current_scene()
