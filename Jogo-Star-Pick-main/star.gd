extends Area2D

var WIDTH = 1250
var HEIGHT = 600
# Limite fixo da tela

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	clamp_screen()

func _on_body_entered(body):
	if body.name == "Ball":
		get_parent().add_score()
		# Soma ponto

		reposition()
		# Move estrela

		var bomb = get_parent().get_node("Bomb")
		# Pega a bomba

		if bomb:
			bomb.reposition()
			# Move a bomba junto

func reposition():
	position = Vector2(
		randf_range(20, WIDTH - 20),
		randf_range(20, HEIGHT - 200)
	)

func clamp_screen():
	position.x = clamp(position.x, 20, WIDTH - 20)
	position.y = clamp(position.y, 20, HEIGHT - 200)
