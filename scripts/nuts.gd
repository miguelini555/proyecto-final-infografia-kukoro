extends Area2D

var ya_recolectada: bool = false
var puntos: int = 10

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if not ya_recolectada and (body.name == "player1" or body.name == "player2"):
		recolectar(body.name)

func recolectar(player_name: String):
	ya_recolectada = true
	sumar_puntos_a_jugador(player_name)
	play_efecto_recoleccion()
	await get_tree().create_timer(0.3).timeout
	queue_free()

func sumar_puntos_a_jugador(player_name: String):
	var canvas_layer = get_node("/root/Node2D/CanvasLayer")
	
	if canvas_layer:
		if player_name == "player1" and canvas_layer.has_method("add_points_player1"):
			canvas_layer.add_points_player1(puntos)
		elif player_name == "player2" and canvas_layer.has_method("add_points_player2"):
			canvas_layer.add_points_player2(puntos)

func play_efecto_recoleccion():
	#Parte visual mas agradable, investigacion
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.1)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.2)
	tween.tween_property(self, "rotation", PI * 2, 0.3)
	tween.parallel().tween_property(self, "modulate", Color.YELLOW, 0.1)
	tween.parallel().tween_property(self, "modulate", Color.WHITE, 0.2)
