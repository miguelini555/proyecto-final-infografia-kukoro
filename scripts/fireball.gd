extends Area2D

var direction: Vector2 = Vector2.LEFT
var speed: float = 300
var damage: int = 10

func _ready():
	if direction == Vector2.LEFT:
		rotation_degrees = 180
	elif direction == Vector2.UP:
		rotation_degrees = 270
	elif direction == Vector2.DOWN:
		rotation_degrees = 90
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float):
	position += direction * speed * delta
	if is_out_of_screen():
		queue_free()

func is_out_of_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

func _on_body_entered(body: Node2D):
	if body.is_in_group("player") or body.is_in_group("player1") or body.is_in_group("player2"):
		if body.has_method("recibir_danio"):
			body.recibir_danio(damage)
	elif body.has_method("take_damage"):
		body.take_damage(damage)
	explode()

func _on_area_entered(area: Area2D):
	if area.is_in_group("player") or area.is_in_group("player1") or area.is_in_group("player2"):
		var jugador = area
		if area.has_method("recibir_danio"):
			jugador.recibir_danio(damage)
		else:
			var parent = area.get_parent()
			if parent and parent.has_method("recibir_danio"):
				parent.recibir_danio(damage)
		explode()

func explode():
	queue_free()
