extends Node

var banco = SQLite.new()

var caminho = "user://ranking.db"


func _ready():

	print("Banco iniciando")

	banco.path = caminho

	print("Abrindo banco em: ", caminho)

	var aberto = banco.open_db()

	if aberto:
		print("Banco aberto com sucesso")
	else:
		print("ERRO ao abrir banco")

	criar_tabela()

	print("Tabela criada/verificada")



func criar_tabela():

	var tabela = {
		"id": {
			"data_type": "INTEGER",
			"primary_key": true,
			"auto_increment": true
		},
		"nome": {
			"data_type": "TEXT"
		},
		"email": {
			"data_type": "TEXT"
		},
		"empresa": {
			"data_type": "TEXT"
		},
		"pontuacao": {
			"data_type": "INTEGER"
		},
		"data": {
			"data_type": "TEXT"
		}
	}


	banco.create_table("ranking", tabela)



func salvar_pontuacao(nome, email, empresa, pontuacao):

	print("Salvando pontuação no banco")

	var data = Time.get_datetime_string_from_system()


	var dados = {
		"nome": nome,
		"email": email,
		"empresa": empresa,
		"pontuacao": pontuacao,
		"data": data
	}


	var resultado = banco.insert_row("ranking", dados)


	if resultado:
		print("Pontuação salva com sucesso")
	else:
		print("Erro ao salvar pontuação")



func pegar_ranking():

	print("Buscando ranking")


	var resultado = banco.select_rows(
		"ranking",
		"",
		["nome", "pontuacao"]
	)


	if resultado.size() > 0:
		resultado.sort_custom(comparar_pontuacao)


	print("Jogadores encontrados: ", resultado.size())


	return resultado



func comparar_pontuacao(a, b):

	return a["pontuacao"] > b["pontuacao"]
