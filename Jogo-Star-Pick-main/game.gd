extends Node2D
# Controla o jogo inteiro

var score = 0
# Pontuação

var shields = 0
# Quantidade de escudos

var max_shields = 3
# Limite máximo

@onready var score_label = $Score
# Referência ao texto de score

@onready var game_over_ui = $GameOverUI
# UI de game over

@onready var game_over_text = $GameOverUI/Control/CenterContainer/TextureRect/VBoxContainer/GameOverText
# Texto de game over

var shield_label = null
# Label de escudo

@onready var star_scene = $Star
@onready var bomb_scene = $Bomb
@onready var ice_scene = $Ice
@onready var fire_scene = $Fire
# Referências base dos objetos

func _ready():
	randomize()
	# Inicializa números aleatórios

	shield_label = find_child("ShieldLabel", true, false)
	# Procura o label de escudo na cena

	update_shield_ui()
	# Atualiza UI

	start_spawning()
	# Inicia spawn automático

func add_score():
	score += 1
	score_label.text = "Score: " + str(score)
	# Atualiza pontuação na tela

func add_shield():
	if shields < max_shields:
		shields += 1
		update_shield_ui()

func use_shield():
	if shields > 0:
		shields -= 1
		update_shield_ui()
		return true
	return false

func update_shield_ui():
	if shield_label != null:
		shield_label.text = "Shield: " + str(shields)

func game_over():
	get_tree().paused = true
	game_over_ui.visible = true
	game_over_text.text = "Game Over\nScore: " + str(score)

func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

# SPAWN AUTOMÁTICO

func start_spawning():
	spawn_star_loop()
	spawn_bomb_loop()
	spawn_fire_loop()
	spawn_ice_loop()

func spawn_star_loop():
	while true:
		await get_tree().create_timer(10).timeout
		var new_star = star_scene.duplicate()
		add_child(new_star)

func spawn_bomb_loop():
	while true:
		await get_tree().create_timer(15).timeout
		var new_bomb = bomb_scene.duplicate()
		add_child(new_bomb)

func spawn_fire_loop():
	while true:
		await get_tree().create_timer(20).timeout
		var new_fire = fire_scene.duplicate()
		add_child(new_fire)

func spawn_ice_loop():
	while true:
		await get_tree().create_timer(25).timeout
		var new_ice = ice_scene.duplicate()
		add_child(new_ice)
