extends CanvasLayer

@onready var lives_label := $VBoxContainer/LivesLabel
@onready var wave_label := $VBoxContainer/WaveLabel
@onready var score_label := $VBoxContainer/ScoreLabel

func _process(_delta):
	lives_label.text = "Vidas: " + str(GameManager.lives)
	score_label.text = "Score: " + str(GameManager.score)

func update_wave(current: int, total: int):
	wave_label.text = "Oleada: " + str(current) + "/" + str(total)
