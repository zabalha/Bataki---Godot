extends Control

var bolas = []
var bola_atual = null

var pontos = 0
var tempo = 30
var sequencia = 0
var maior_sequencia = 0

var ultimo_multiplicador = 1

var esperando_proxima = false
var jogo_finalizado = false

var cor_original_tempo


@onready var label_pontos = $PainelPontos/LabelPontos
@onready var painel_tempo = $PainelTempo
@onready var label_tempo = $PainelTempo/LabelContador
@onready var label_sequencia = $LabelSequencia

@onready var painel_multiplicador = $PainelMultiplicador
@onready var label_multiplicador = $PainelMultiplicador/LabelMultiplicador

@onready var label_combo = $LabelCombo

@onready var timer = $Timer
@onready var timer_tempo = $TimerTempo

@onready var style_tempo = $PainelTempo.get_theme_stylebox("panel").duplicate()



func _ready():

	painel_tempo.add_theme_stylebox_override("panel", style_tempo)

	cor_original_tempo = style_tempo.bg_color

	carregar_bolas()
	conectar_bolas()

	atualizar_pontos()
	atualizar_tempo()
	atualizar_sequencia()

	painel_multiplicador.visible = false
	label_combo.visible = false

	escolher_bola()



func carregar_bolas():

	bolas = [
		$Grade/Bola,
		$Grade/Bola2,
		$Grade/Bola3,
		$Grade/Bola4,
		$Grade/Bola5,
		$Grade/Bola6,
		$Grade/Bola7,
		$Grade/Bola8,
		$Grade/Bola9
	]



func conectar_bolas():

	for bola in bolas:

		bola.bola_clicada.connect(
			func():
				_on_bola_clicada(bola)
		)



func escolher_bola():

	if jogo_finalizado:
		return


	if bola_atual:

		bola_atual.apagar()


	bola_atual = bolas.pick_random()

	bola_atual.acender()



func _on_bola_clicada(bola):

	if jogo_finalizado:
		return


	if esperando_proxima:
		return


	if bola != bola_atual:

		zerar_sequencia()

		return



	esperando_proxima = true


	sequencia += 1


	if sequencia > maior_sequencia:

		maior_sequencia = sequencia



	var multiplicador = 1 + int(sequencia / 5)


	pontos += 10 * multiplicador


	atualizar_pontos()
	atualizar_sequencia()


	if multiplicador > ultimo_multiplicador:

		mostrar_combo(multiplicador)

		ultimo_multiplicador = multiplicador



	bola.mostrar_clicada()


	timer.start()


	await get_tree().create_timer(0.15).timeout


	escolher_bola()


	esperando_proxima = false




func zerar_sequencia():

	sequencia = 0
	ultimo_multiplicador = 1

	atualizar_sequencia()




func atualizar_pontos():

	label_pontos.text = str(pontos)




func atualizar_tempo():

	label_tempo.text = str(tempo) + "s"




func atualizar_sequencia():

	label_sequencia.text = str(sequencia)

	atualizar_multiplicador()




func atualizar_multiplicador():

	var multiplicador = 1 + int(sequencia / 5)


	if multiplicador <= 1:

		painel_multiplicador.visible = false


	else:

		painel_multiplicador.visible = true

		label_multiplicador.text = "x" + str(multiplicador)




func mostrar_combo(multiplicador):

	label_combo.text = "COMBO X" + str(multiplicador)

	label_combo.visible = true

	label_combo.scale = Vector2(0.5,0.5)
	label_combo.modulate.a = 0.0


	var tween = create_tween()


	tween.parallel().tween_property(
		label_combo,
		"scale",
		Vector2(1,1),
		0.25
	)


	tween.parallel().tween_property(
		label_combo,
		"modulate:a",
		1.0,
		0.25
	)


	await tween.finished


	await get_tree().create_timer(0.8).timeout


	var tween_saida = create_tween()


	tween_saida.tween_property(
		label_combo,
		"modulate:a",
		0.0,
		0.3
	)


	await tween_saida.finished


	label_combo.visible = false




func atualizar_alerta_tempo():

	if tempo <= 5:

		style_tempo.bg_color = Color("#8B3030")

	else:

		style_tempo.bg_color = cor_original_tempo




func _on_timer_timeout():

	zerar_sequencia()

	escolher_bola()




func _on_timer_tempo_timeout():

	if jogo_finalizado:
		return


	tempo -= 1


	atualizar_tempo()
	atualizar_alerta_tempo()


	if tempo <= 0:

		finalizar_jogo()




func finalizar_jogo():

	jogo_finalizado = true

	timer.stop()
	timer_tempo.stop()


	if bola_atual:

		bola_atual.apagar()


	print("Fim de jogo")
	print("Pontuação final: ", pontos)
	print("Maior sequência: ", maior_sequencia)


	DadosJogo.pontuacao = pontos
	DadosJogo.maior_sequencia = maior_sequencia


	Banco.salvar_pontuacao(
		DadosJogo.nome,
		DadosJogo.email,
		DadosJogo.empresa,
		DadosJogo.pontuacao
	)


	get_tree().change_scene_to_file("res://pontuacao.tscn")
