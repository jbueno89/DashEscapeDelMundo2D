extends Area2D

enum Tipo { MANZANA, DORADA, AZUL, ENEMIGO }

var tipo := Tipo.MANZANA
var speed := 100
var sprite_enemigo := preload("res://Assets/spike.png")

@onready var sprite := $Sprite

func _ready() -> void:
	randomize()
	var r := randf()

	# Definir tipo con probabilidades
	if r < 0.4:
		tipo = Tipo.MANZANA
		sprite.modulate = Color(1, 1, 1)  # blanca / normal
	elif r < 0.5:
		tipo = Tipo.DORADA
		sprite.modulate = Color(1, 0.84, 0)  # dorada
	elif r < 0.6:
		tipo = Tipo.AZUL
		sprite.modulate = Color(0.4, 0.6, 1)  # azul (escudo)
	else:
		tipo = Tipo.ENEMIGO
		sprite.texture = sprite_enemigo
		sprite.modulate = Color(1, 1, 1)

func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > get_viewport_rect().size.y + 64:
		queue_free()

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("Player"):
		return

	match tipo:
		Tipo.MANZANA:
			body.subirScore(1)
		Tipo.DORADA:
			body.subirScore(5)
		Tipo.AZUL:
			body.activarEscudo()
		Tipo.ENEMIGO:
			if not body.tieneEscudo:
				body.morirse()
	queue_free()
