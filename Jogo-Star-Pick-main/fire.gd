extends Area2D
# Área que dá boost de velocidade

var boost = 1.8
# Multiplicador de velocidade

var time = 10.0
# Tempo do efeito

var WIDTH = 1250
var HEIGHT = 600

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	clamp_screen()

func _on_body_entered(body):
	if body.name == "Ball":
		body.current_speed_multiplier = boost
		# Aumenta velocidade da bola

		apply_boost(body)
		# Aplica tempo do efeito

		reposition_fire()
		# Move o fire

func apply_boost(body):
	await get_tree().create_timer(time).timeout
	# Espera 10 segundos

	body.current_speed_multiplier = 1.0
	# Volta ao normal

func reposition_fire():
	var screen = get_viewport_rect().size
	
	position = Vector2(
		randf_range(20, screen.x - 20),
		randf_range(20, screen.y - 200)
	)

func clamp_screen():
	var screen = get_viewport_rect().size
	
	position.x = clamp(position.x, 20, screen.x - 20)
	position.y = clamp(position.y, 20, screen.y - 200)
