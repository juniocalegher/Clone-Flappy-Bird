# Tela de gameover
extends Control

# Botao de restart puxa a arvore de mudanca de cena, levando para a cena "menu.tscn"
func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://scripts/menu.tscn")
	

# Botao quit puxa a arvore quit (sair) e fecha o jogo
func _on_quit_pressed() -> void:
	get_tree().quit()
	

# Botao "back to menu" puxa a arvore de mudanca de cena, levando para a cena "menu_inicial.tscn"
func _on_menu_principal_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/menu_inicial.tscn")
