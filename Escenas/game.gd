extends Node

@onready var player = $player
@onready var score_label = $ScoreLabel
@onready var death_screen = $DeathScreen
@onready var juego_sonido = $JuegoSonido

var scoreJugador := 0

func _ready() -> void:
	if player:
		player.connect("scoreUP", Callable(self, "_on_score_up"))
		player.connect("playerDied", Callable(self, "_on_player_died"))
	if juego_sonido:
		juego_sonido.play()

func _on_score_up(puntos: int) -> void:
	scoreJugador += puntos
	score_label.text = str(scoreJugador)

func _on_player_died() -> void:
	death_screen.show()
	get_tree().paused = true
