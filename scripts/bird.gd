#Bird.gd com morte e pontuacao funcionando
extends CharacterBody2D

var gravity = 800
var jump = -300

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	
	if Input.is_action_just_pressed("flap"):
		velocity.y = jump
	
	move_and_slide()

func _on_body_entered(body):
	if body.is_in_group("canos"):
		game_over()

func game_over():
	get_tree().change_scene_to_file("res://cenas/gameover.tscn")
