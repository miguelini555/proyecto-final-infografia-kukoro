extends Node2D

@onready var counter_label: Label = $HBoxContainer/counter_label
var timer: Timer
var tiempo_restante: int = 40
var juego_activo: bool = true

func _ready():
	if not counter_label:
		push_error("No se encontró counter_label")
		return
	
	# Timer
	crear_timer()
	
	counter_label.text = "40"

func crear_timer():
	timer = Timer.new()
	timer.name = "Temporizador"
	add_child(timer)
	
	timer.wait_time = 1.0
	timer.one_shot = false
	timer.timeout.connect(_on_timer_timeout)
	timer.start()

func _on_timer_timeout():
	if not juego_activo:
		return
	
	tiempo_restante -= 1
	actualizar_label()
	
	if tiempo_restante <= 10:
		manejar_efectos_especiales()
	
	if tiempo_restante <= 0:
		detener_temporizador()

func actualizar_label():
	if counter_label:
		counter_label.text = str(tiempo_restante)

func manejar_efectos_especiales():
	match tiempo_restante:
		10, 9, 8, 7, 6:
			counter_label.add_theme_color_override("font_color", Color.YELLOW)
		5, 4, 3, 2, 1:
			counter_label.add_theme_color_override("font_color", Color.RED)
			hacer_parpadeo()
		0:
			counter_label.add_theme_color_override("font_color", Color.DARK_RED)

func hacer_parpadeo():
	var tween = create_tween()
	tween.tween_property(counter_label, "modulate:a", 0.3, 0.2)
	tween.tween_property(counter_label, "modulate:a", 1.0, 0.2)

func detener_temporizador():
	juego_activo = false
	timer.stop()
	counter_label.text = "¡TIEMPO!"	
	congelar_juego()

func congelar_juego():
	get_tree().paused = true
	detener_jugadores()
	mostrar_mensaje_final()

func detener_jugadores():
	var jugadores = get_tree().get_nodes_in_group("jugadores")
	
	if jugadores.size() == 0:
		jugadores = get_tree().get_nodes_in_group("player")
	if jugadores.size() == 0:
		for nodo in get_tree().get_nodes_in_group(""):
			if nodo is CharacterBody2D:
				jugadores.append(nodo)
	for jugador in jugadores:
		if jugador is CharacterBody2D:
			jugador.set_physics_process(false)
			jugador.velocity = Vector2.ZERO
			jugador.set_process(false)

func mostrar_mensaje_final():
	var mensaje = Label.new()
	mensaje.name = "MensajeGameOver"
	mensaje.text = "¡TIEMPO AGOTADO!\nGAME OVER"
	mensaje.position = Vector2(400, 300)
	mensaje.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	mensaje.add_theme_font_size_override("font_size", 48)
	mensaje.add_theme_color_override("font_color", Color.RED)
	mensaje.add_theme_constant_override("outline_size", 4)
	mensaje.add_theme_color_override("font_outline_color", Color.WHITE)
	
	add_child(mensaje)

func pausar_temporizador():
	if timer:
		timer.paused = true

func reanudar_temporizador():
	if timer:
		timer.paused = false

func obtener_tiempo_restante() -> int:
	return tiempo_restante

func esta_juego_activo() -> bool:
	return juego_activo
