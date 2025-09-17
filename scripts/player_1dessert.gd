extends CharacterBody2D

const SPEED = 300

const FireballScene = preload("res://scenes/fireball.tscn")
var fireball_cooldown: Timer

var vida_maxima: int = 100
var vida_actual: int = 100
@onready var vida_label: Label = get_node("/root/Node2D/CanvasLayer/life_label")

func _ready():
	print("🔵 Player1 _ready() iniciado")
	crear_cooldown_timer()
	vida_actual = vida_maxima
	actualizar_label_vida()
	add_to_group("player")
	add_to_group("player1")

func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO
	if Input.is_action_pressed("ui_down"):
		velocity.y = SPEED
	elif Input.is_action_pressed("ui_up"):
		velocity.y = -SPEED
	move_and_slide()
	handle_shooting()

func crear_cooldown_timer():
	fireball_cooldown = Timer.new()
	fireball_cooldown.name = "FireballCooldown"
	fireball_cooldown.wait_time = 0.5
	fireball_cooldown.one_shot = true
	add_child(fireball_cooldown)

func handle_shooting():
	if Input.is_action_just_pressed("ui_left") and fireball_cooldown.is_stopped():
		shoot_fireball()
		fireball_cooldown.start()

func shoot_fireball():
	var fireball_instance = FireballScene.instantiate()
	get_parent().add_child(fireball_instance)
	fireball_instance.global_position = global_position + (Vector2.LEFT * 30)
	fireball_instance.direction = Vector2.LEFT
	fireball_instance.speed = 300
	
func actualizar_label_vida():
	if vida_label:
		vida_label.text = str(vida_actual) + " HP"
	else:
		vida_label = get_node_or_null("/root/Main/CanvasLayer/life_label")
		if vida_label:
			vida_label.text = str(vida_actual) + " HP"

func recibir_danio(cantidad: int):
	vida_actual -= cantidad
	if vida_actual < 0:
		vida_actual = 0
	actualizar_label_vida()
	if vida_actual <= 0:
		morir()

func curar(cantidad: int):
	vida_actual += cantidad
	if vida_actual > vida_maxima:
		vida_actual = vida_maxima
	actualizar_label_vida()

func morir():
	queue_free()

func get_cooldown_status() -> String:
	if fireball_cooldown.is_stopped():
		return "Listo para disparar"
	else:
		return "En cooldown: " + str(fireball_cooldown.time_left) + "s"

func get_vida_actual() -> int:
	return vida_actual

func get_vida_maxima() -> int:
	return vida_maxima
