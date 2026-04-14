extends Area2D

@export var next_scene: PackedScene

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if not body.is_in_group("player"):
		return

	if next_scene == null:
		push_error("LevelEnd: next_scene no asignada")
		return

	get_tree().change_scene_to_packed(next_scene)
