extends CanvasLayer

var score_player1: int = 0
var score_player2: int = 0

@onready var score_label_p1: Label = $score1
@onready var score_label_p2: Label = $score2
@onready var vida_label_reference: Label = get_node("root/Node2D/CanvasLayer/VidaLabel")

func _ready():
	actualizar_scores()

func add_points(player: String, cantidad: int):
	match player:
		"player1":
			score_player1 += cantidad
			animar_score(score_label_p1)
		"player2":
			score_player2 += cantidad
			animar_score(score_label_p2)
	
	actualizar_scores()

func actualizar_scores():
	if score_label_p1:
		score_label_p1.text = "Player1: " + str(score_player1)
	if score_label_p2:
		score_label_p2.text = "Player2: " + str(score_player2)

func animar_score(label: Label):
	if label:
		var tween = create_tween()
		tween.tween_property(label, "scale", Vector2(1.2, 1.2), 0.1)
		tween.tween_property(label, "scale", Vector2(1.0, 1.0), 0.1)
		tween.parallel().tween_property(label, "modulate", Color.GREEN, 0.1)
		tween.parallel().tween_property(label, "modulate", Color.WHITE, 0.1)

func add_points_player1(cantidad: int):
	add_points("player1", cantidad)

func add_points_player2(cantidad: int):
	add_points("player2", cantidad)

func get_score_player1() -> int:
	return score_player1

func get_score_player2() -> int:
	return score_player2
