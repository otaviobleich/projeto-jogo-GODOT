extends CharacterBody2D
# Define que este objeto usa física de personagem 2D (movimento com colisão)

var gravity = 900
# Valor da gravidade. Faz a bola cair para baixo ao longo do tempo.

var bounce = -900
# Força do pulo (negativo = sobe). Quanto mais negativo, mais alto pula.

var speed = 600
# Velocidade horizontal da bola (esquerda/direita)

var current_speed_multiplier = 1.0
# Multiplicador de velocidade (usado pelo gelo e fogo)

func _physics_process(delta):
# Função chamada automaticamente a cada frame da física

	velocity.y += gravity * delta
	# Aplica gravidade continuamente no eixo Y

	var direction = 0
	# Variável que guarda direção horizontal (-1, 0, 1)

	direction += Input.get_axis("ui_left", "ui_right")
	# Captura input do teclado (esquerda/direita)

	var accel = Input.get_accelerometer()
	# Pega dados do acelerômetro (celular)

	direction += accel.x
	# Adiciona inclinação do celular ao movimento

	velocity.x = direction * speed * current_speed_multiplier
	# Define velocidade horizontal com base na direção e efeitos (gelo/fogo)

	if is_on_floor():
	# Verifica se está no chão

		velocity.y = bounce
		# Faz a bola pular novamente

	move_and_slide()
	# Aplica o movimento com colisão automaticamente
