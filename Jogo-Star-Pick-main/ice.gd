extends Area2D

var WIDTH = 1250
var HEIGHT = 600

var slow_amount = 0.3
# Reduz velocidade

var slow_time = 10.0
# Tempo do efeito

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	clamp_screen()

func _on_body_entered(body):
	if body.name == "Ball":
		body.current_speed_multiplier = slow_amount
		# Diminui velocidade

		apply_slow(body)
		reposition_ice()

func apply_slow(body):
	await get_tree().create_timer(slow_time).timeout
	body.current_speed_multiplier = 1.0
	# Volta ao normal

func reposition_ice():
	var screen = get_viewport_rect().size
	
	position = Vector2(
		randf_range(20, screen.x - 20),
		randf_range(20, screen.y - 200)
	)

func clamp_screen():
	var screen = get_viewport_rect().size
	
	position.x = clamp(position.x, 20, screen.x - 20)
	position.y = clamp(position.y, 20, screen.y - 200)
