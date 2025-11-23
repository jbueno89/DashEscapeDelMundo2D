extends Node2D

var ColeccionableEscena := preload("res://Escenas/coleccionable.tscn")
var dificultad: float = 0.0
var velocidad_base: float = 100.0
var tiempo_minimo: float = 0.6

@onready var timer := $Timer

func _ready() -> void:
	randomize()
	timer.wait_time = randf_range(2.0, 4.0)
	timer.start()

func _on_timer_timeout() -> void:
	dificultad += 0.05
	if timer.wait_time > tiempo_minimo:
		timer.wait_time = max(tiempo_minimo, timer.wait_time - 0.05)

	var coleccionable := ColeccionableEscena.instantiate()

	# Corregido: verificar si existe la variable speed
	if "speed" in coleccionable:
		coleccionable.speed = velocidad_base + dificultad * 50.0

	var viewport_rect := get_viewport_rect()
	var margen_x := 32
	var pos_x := randf_range(margen_x, viewport_rect.size.x - margen_x)
	var pos_y := -margen_x
	coleccionable.position = Vector2(pos_x, pos_y)

	add_child(coleccionable)

	timer.wait_time = randf_range(1.5, 3.5)
	timer.start()
