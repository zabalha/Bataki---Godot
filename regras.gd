extends Control


func _on_botao_comecar_pressed() -> void:
	get_tree().change_scene_to_file("res://contagem.tscn")
