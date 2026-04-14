extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var lives_label = $LivesLabel

func _ready():
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.lives_changed.connect(_on_lives_changed)
	score_label.text = "Score: 0"
	lives_label.text = "Vidas: 3"

func _on_score_changed(new_score):
	score_label.text = "Score: %d" % new_score

func _on_lives_changed(new_lives):
	lives_label.text = "Vidas: %d" % new_lives
