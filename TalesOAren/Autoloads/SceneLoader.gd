extends Node

var _next_scene: PackedScene = null

func change_scene(scene: PackedScene):
	if scene == null:
		push_error("SceneLoader: escena nula")
		return

	_next_scene = scene
	get_tree().change_scene_to_file("res://UI/LoadingScreen.tscn")

func go_to_next_scene():
	if _next_scene == null:
		push_error("SceneLoader: no hay escena siguiente")
		return

	get_tree().change_scene_to_packed(_next_scene)
	_next_scene = null
