extends Control

@onready var numero = $LabelNumero
@onready var glow = $LabelGlow


func _ready() -> void:
	iniciar_contagem()


func iniciar_contagem() -> void:
	numero.text = "3"
	glow.text = "3"

	await get_tree().create_timer(1.0).timeout

	numero.text = "2"
	glow.text = "2"

	await get_tree().create_timer(1.0).timeout

	numero.text = "1"
	glow.text = "1"

	await get_tree().create_timer(1.0).timeout

	get_tree().change_scene_to_file("res://jogo.tscn")
