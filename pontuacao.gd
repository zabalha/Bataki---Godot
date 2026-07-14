extends Control


@onready var label_pontuacao = $LabelPontuacaoFinal
@onready var label_mensagem = $LabelMensagem

@onready var lista_ranking = $PainelRanking/ScrollRanking/ListaRanking
@onready var modelo_linha = $PainelRanking/ScrollRanking/ListaRanking/LinhaRanking



func _ready():

	label_pontuacao.text = str(DadosJogo.pontuacao)

	label_mensagem.text = "MANDOU MUITO BEM,\n" + DadosJogo.nome.to_upper() + "!"

	modelo_linha.visible = false

	mostrar_ranking()



func mostrar_ranking():

	var ranking = Banco.pegar_ranking()

	var posicao = 1


	for jogador in ranking:

		if posicao > 10:
			break


		var nova_linha = modelo_linha.duplicate()

		nova_linha.visible = true


		var ranking_nome = nova_linha.get_node("LabelNome")
		var ranking_pontuacao = nova_linha.get_node("LabelPontuacao")


		ranking_nome.text = str(posicao) + "º  " + jogador["nome"]

		ranking_pontuacao.text = str(jogador["pontuacao"])


		ranking_nome.add_theme_color_override(
			"font_color",
			Color.BLACK
		)

		ranking_pontuacao.add_theme_color_override(
			"font_color",
			Color.BLACK
		)


		lista_ranking.add_child(nova_linha)


		posicao += 1



func _on_botao_jogar_novamente_pressed():

	get_tree().change_scene_to_file("res://contagem.tscn")



func _on_botao_inicio_pressed():

	get_tree().change_scene_to_file("res://tela inicial.tscn")
