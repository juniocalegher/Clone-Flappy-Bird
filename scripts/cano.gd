#cano.gd com morte e pontuacao funcionando

extends Node2D

var speed = -200

signal scored 

func _process(delta: float) -> void:
	position.x += speed * delta
	if position.x < - 100:
		queue_free()
		

#Quando o corpo com nome "bird" entrar em contato com o body de score ele marcara pontuacao
func _on_body_entered(body) -> void:
	if body.name == "bird":
		emit_signal("scored")

#Quando o corpo com nome "bird" entrar em contato com o corpo de "CanoCima" e "CanoBaixo" mudara a cena para gameover
func _on_cano_cima_body_entered(body) -> void:
	if body.name == "bird":
		get_tree().change_scene_to_file("res://cenas/gameover.tscn")

func _on_cano_baixo_body_entered(body) -> void:
	if body.name == "bird":
		get_tree().change_scene_to_file("res://cenas/gameover.tscn")
