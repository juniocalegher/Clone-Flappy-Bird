#menu.gd
extends Node2D

@export var cano_cena: PackedScene
var score = 0

func _ready() -> void:
	$spawn_cano.start()

func _on_spawn_cano_timeout() -> void:
	if cano_cena == null:
		return
		
	var cano = cano_cena.instantiate()
	var random_y = randf_range(-100, 100)
	cano.position = Vector2(400, random_y)
	
	cano.connect("scored", cano_pontuacao)
	add_child(cano)

func cano_pontuacao():
	score += 1
	$pontuacao.text = str(score)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "bird":
		get_tree().change_scene_to_file("res://cenas/gameover.tscn")
