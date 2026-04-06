extends Area2D
# Área de detecção (não bloqueia movimento)

var WIDTH = 1250
var HEIGHT = 600
# Define limite fixo da tela

func _ready():
	body_entered.connect(_on_body_entered)
	# Conecta evento de colisão

func _process(delta):
	clamp_screen()
	# Garante que nunca saia da tela

func _on_body_entered(body):
# Quando algo entra na área

	if body.name == "Ball":
	# Se for a bola

		if get_parent().use_shield():
			reposition()
			# Se tiver escudo, só move a bomba
		else:
			get_parent().game_over()
			# Se não tiver, perde o jogo

func reposition():
# Move para posição aleatória

	position = Vector2(
		randf_range(20, WIDTH - 20),
		randf_range(20, HEIGHT - 200)
	)

func clamp_screen():
# Limita posição dentro da tela

	position.x = clamp(position.x, 20, WIDTH - 20)
	position.y = clamp(position.y, 20, HEIGHT - 200)
