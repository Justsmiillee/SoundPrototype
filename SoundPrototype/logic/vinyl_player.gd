
extends Node3D

@onready var interaction_area: Area3D = $Area3D

var player_near: bool = false


func _ready() -> void:
	interaction_area.body_entered.connect(_on_body_entered)
	interaction_area.body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
	if player_near and Input.is_action_just_pressed("interact"):
		FmodServer.play_one_shot("event:/VinylPlayer")
		


func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		player_near = true


func _on_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		player_near = false
