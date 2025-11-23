extends CharacterBody2D

var speed := 100
var gravity := 500
var jump_force := -250

signal scoreUP(puntos)
signal playerDied

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var subir_sonido = $SubirSonido
@onready var morir_sonido = $MorirSonido

var tieneEscudo := false
var escudo_timer := 0.0

func _physics_process(delta: float) -> void:
	var input_x := Input.get_axis("ui_left", "ui_right")
	velocity.x = move_toward(velocity.x, input_x * speed, 10)

	if not is_on_floor():
		velocity.y += gravity * delta
	elif Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_force

	move_and_slide()

	if velocity.x != 0:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")

	if input_x != 0:
		animated_sprite_2d.flip_h = input_x < 0

	# Si hay escudo, contar tiempo y mostrar aura
	if tieneEscudo:
		escudo_timer -= delta
		animated_sprite_2d.modulate = Color(0.5, 0.8, 1, 1)
		if escudo_timer <= 0:
			tieneEscudo = false
			animated_sprite_2d.modulate = Color(1, 1, 1, 1)

# === Interacciones ===
func subirScore(puntos := 1) -> void:
	if subir_sonido:
		subir_sonido.pitch_scale = randf_range(0.9, 1.2)
		subir_sonido.play()
	emit_signal("scoreUP", puntos)

func morirse() -> void:
	if morir_sonido:
		morir_sonido.play()
	animated_sprite_2d.play("hurt")
	emit_signal("playerDied")

func activarEscudo() -> void:
	tieneEscudo = true
	escudo_timer = 3.0
