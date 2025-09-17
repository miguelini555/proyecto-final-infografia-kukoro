extends Node2D

signal bioma_selected(bioma_name)

@onready var vbox_container = $VBoxContainer
@onready var vbox_container2 = $VBoxContainer2
@onready var vbox_container3 = $VBoxContainer3

func _ready():
	conectar_botones()

func conectar_botones():
	for i in range(vbox_container.get_child_count()):
		var boton = vbox_container.get_child(i)
		if boton is TextureButton:
			boton.connect("pressed", _on_boton_pressed.bind(1))
	
	for i in range(vbox_container2.get_child_count()):
		var boton = vbox_container2.get_child(i)
		if boton is TextureButton:
			boton.connect("pressed", _on_boton_pressed.bind(2))
	
	for i in range(vbox_container3.get_child_count()):
		var boton = vbox_container3.get_child(i)
		if boton is TextureButton:
			boton.connect("pressed", _on_boton_pressed.bind(3))

func _on_boton_pressed(numero_bioma):
	match numero_bioma:
		1:
			cambiar_a_escena("res://scenes/playa.tscn")
		2:
			cambiar_a_escena("res://scenes/bosque.tscn")
		3:
			cambiar_a_escena("res://scenes/desierto.tscn")

func cambiar_a_escena(ruta_escena):
	if FileAccess.file_exists(ruta_escena):
		get_tree().change_scene_to_file(ruta_escena)
		print("Cargando escena: ", ruta_escena)
	else:
		print("ERROR: No se encuentra la escena: ", ruta_escena)
