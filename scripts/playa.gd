extends Node2D

const PezScene = preload("res://scenes/fish.tscn")

@onready var area_node = $TextureRect2
var peces = []
var reloj_reubicacion: Timer
var numero_peces: int = 5

var temporizador_principal: Timer
var tiempo_restante: int = 40
var juego_activo: bool = true
@onready var counter_label: Label = $HBoxContainer/counter_label

func _ready():
	if not area_node:
		return
	if counter_label:
		counter_label.text = str(tiempo_restante)	
	crear_timer_principal()
	crear_timer_reubicacion()
	generar_peces_iniciales()

func crear_timer_principal():
	temporizador_principal = Timer.new()
	temporizador_principal.name = "TemporizadorPrincipal"
	add_child(temporizador_principal)
	temporizador_principal.wait_time = 1.0  # 1 segundo
	temporizador_principal.one_shot = false
	temporizador_principal.timeout.connect(_on_timer_principal_timeout)
	temporizador_principal.start()

func _on_timer_principal_timeout():
	if not juego_activo:
		return
	tiempo_restante -= 1
	actualizar_label_tiempo()
	if tiempo_restante <= 0:
		detener_juego()

func actualizar_label_tiempo():
	if counter_label:
		counter_label.text = str(tiempo_restante)

func detener_juego():
	juego_activo = false
	temporizador_principal.stop()
	
	if counter_label:
		counter_label.text = "¡TIEMPO!"
	
func crear_timer_reubicacion():
	reloj_reubicacion = Timer.new()
	reloj_reubicacion.wait_time = 5.0
	reloj_reubicacion.one_shot = false
	reloj_reubicacion.timeout.connect(reubicar_todos_los_peces)
	add_child(reloj_reubicacion)
	reloj_reubicacion.start()

func generar_peces_iniciales():
	limpiar_todos_los_peces()
	for i in range(numero_peces):
		generar_pez()
	

func generar_pez():
	var pez_instance = PezScene.instantiate()
	add_child(pez_instance)
	peces.append(pez_instance)
	posicionar_pez_aleatorio(pez_instance)
	return pez_instance

func posicionar_pez_aleatorio(pez: Node):
	var viewport_size = get_viewport().get_visible_rect().size
	
	var nueva_posicion = Vector2(
		randf_range(100, viewport_size.x - 100),
		randf_range(100, viewport_size.y - 100)
	)
	
	pez.position = nueva_posicion
	pez.z_index = 10

func reubicar_todos_los_peces():
	if not juego_activo:
		return
	for pez in peces:
		if is_instance_valid(pez):
			posicionar_pez_aleatorio(pez)
		else:
			peces.erase(pez)
	if peces.size() < numero_peces:
		var peces_faltantes = numero_peces - peces.size()
		for i in range(peces_faltantes):
			generar_pez()

func limpiar_todos_los_peces():
	for pez in peces:
		if is_instance_valid(pez):
			pez.queue_free()
	peces.clear()

func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_SPACE:
			reubicar_todos_los_peces()
		elif event.keycode == KEY_R:
			generar_peces_iniciales()
		elif event.keycode == KEY_P:
			pausar_reubicacion()
		elif event.keycode == KEY_C:
			continuar_reubicacion()

func pausar_reubicacion():
	if reloj_reubicacion:
		reloj_reubicacion.paused = true

func continuar_reubicacion():
	if reloj_reubicacion:
		reloj_reubicacion.paused = false

func cambiar_numero_peces(nuevo_numero: int):
	numero_peces = nuevo_numero
	
	if peces.size() > numero_peces:
		while peces.size() > numero_peces:
			var pez = peces.pop_back()
			if is_instance_valid(pez):
				pez.queue_free()
	elif peces.size() < numero_peces:
		for i in range(numero_peces - peces.size()):
			generar_pez()

func cambiar_intervalo_reubicacion(nuevo_intervalo: float):
	if reloj_reubicacion:
		reloj_reubicacion.wait_time = nuevo_intervalo
	
