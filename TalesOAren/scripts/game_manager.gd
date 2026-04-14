extends Node

var score: int = 0
var lives: int = 3

signal score_changed(new_score)
signal lives_changed(new_lives)

func add_score(points: int):
	score += points
	emit_signal("score_changed", score)

func lose_life():
	lives -= 1
	emit_signal("lives_changed", lives)

func reset():
	score = 0
	lives = 3
	emit_signal("score_changed", score)
	emit_signal("lives_changed", lives)	
