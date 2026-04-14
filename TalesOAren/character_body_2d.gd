extends CharacterBody2D

@export var speed := 180.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var last_dir := Vector2.DOWN

func _physics_process(delta):
	var dir := Vector2.ZERO

	if Input.is_action_pressed("run_right"):
		dir.x += 1
	if Input.is_action_pressed("run_left"):
		dir.x -= 1
	if Input.is_action_pressed("run_down"):
		dir.y += 1
	if Input.is_action_pressed("run_up"):
		dir.y -= 1

	if dir != Vector2.ZERO:
		dir = dir.normalized()
		last_dir = dir
		velocity = dir * speed
		play_run(dir)
	else:
		velocity = Vector2.ZERO
		play_idle()

	move_and_slide()

func play_run(dir: Vector2):
	if abs(dir.x) > abs(dir.y):
		anim.play("run_right" if dir.x > 0 else "run_left")
	else:
		anim.play("run_down" if dir.y > 0 else "run_up")

func play_idle():
	if abs(last_dir.x) > abs(last_dir.y):
		anim.play("idle_right" if last_dir.x > 0 else "idle_left")
	else:
		anim.play("idle_down" if last_dir.y > 0 else "idle_up")
