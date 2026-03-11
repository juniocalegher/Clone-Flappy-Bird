#tela inicial
extends Control

# Se o botao start for pressionado ele chama a arvore de mudanca de cena, indo para a cena menu (inicia o jogo)
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scripts/menu.tscn")
	

# Se o botao quit for pressionado ele chama a arvore quit (saida) e o jogo fecha
func _on_quit_pressed() -> void:
	get_tree().quit()

@onready var SobrePanel = $SobrePanel

# Se o botao "sobre" for pressionado ele altera a transparencia do Panel intitulado ("$SobrePanel") para ativado
func _on_sobre_button_pressed() -> void:
	$SobrePanel.visible = true

# Panel ativado mostra a label (texto) de sobre, tornando visivel tambem o botao fechar

# Se o botao "fechar" for pressionado ele altera a transparencia do Panel intitulado ("$SobrePanel") para desativado
func _on_fechar_button_pressed() -> void:
	$SobrePanel.visible = false
