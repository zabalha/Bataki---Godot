extends Control

signal bola_clicada

@onready var normal = $Normal
@onready var aura = $Aura
@onready var glow = $Glow
@onready var clicada = $Clicada
@onready var botao = $Botao

var ja_clicada = false


func _ready() -> void:
	botao.pressed.connect(_on_botao_pressed)
	apagar()


func acender():

	ja_clicada = false

	normal.visible = false
	aura.visible = true
	glow.visible = true
	clicada.visible = false

	botao.visible = true



func apagar():

	ja_clicada = false

	normal.visible = true
	aura.visible = false
	glow.visible = false
	clicada.visible = false

	botao.visible = true

	scale = Vector2(1, 1)



func mostrar_clicada():

	if ja_clicada:
		return

	ja_clicada = true

	normal.visible = false
	aura.visible = false
	glow.visible = false
	clicada.visible = true


	await get_tree().create_timer(0.15).timeout

	apagar()



func _on_botao_pressed():

	print("Clique recebido na bola: ", name)

	if ja_clicada:
		print("Essa bola já foi clicada")
		return

	bola_clicada.emit()
