extends Node

var banco = SQLite.new()

var caminho = "user://ranking.db"


func _ready():

	banco.path = caminho

	banco.open_db()

	criar_tabela()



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

	var data = Time.get_datetime_string_from_system()


	var dados = {
		"nome": nome,
		"email": email,
		"empresa": empresa,
		"pontuacao": pontuacao,
		"data": data
	}


	banco.insert_row("ranking", dados)



func pegar_ranking():

	var resultado = banco.select_rows(
		"ranking",
		"",
		["nome", "pontuacao"]
	)


	resultado.sort_custom(comparar_pontuacao)


	return resultado



func comparar_pontuacao(a, b):

	return a["pontuacao"] > b["pontuacao"]
