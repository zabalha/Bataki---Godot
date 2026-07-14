extends Control


@onready var campo_nome = $CampoNome


func _on_botao_continuar_pressed() -> void:

	if campo_nome.text.strip_edges() == "":

		print("Nome obrigatório")

	else:

		DadosJogo.nome = campo_nome.text.strip_edges()

		get_tree().change_scene_to_file("res://regras.tscn")



func _on_botao_inicio_pressed() -> void:

	get_tree().change_scene_to_file("res://tela inicial.tscn")
