extends CanvasLayer

@onready var life_label: Label = $life_label
@onready var life_label2: Label = $life_label2

func _ready():
	if life_label:
		life_label.text = "50 HP"
	if life_label2:
		life_label2.text = "50 HP"
	
func actualizar_vida_jugador(jugador_num: int, vida: int):
	match jugador_num:
		1:
			if life_label:
				life_label.text = str(vida) + " HP"
		2:
			if life_label2:
				life_label2.text = str(vida) + " HP"

func obtener_vida_jugador(jugador_num: int) -> int:
	match jugador_num:
		1:
			if life_label:
				return int(life_label.text.replace(" HP", ""))
		2:
			if life_label2:
				return int(life_label2.text.replace(" HP", ""))
	return 0
