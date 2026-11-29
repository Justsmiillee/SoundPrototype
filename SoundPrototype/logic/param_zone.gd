
extends Node3D

@onready var interaction_area: Area3D = $Area3D
@onready var parent: FmodEventEmitter3D = get_parent()
@export var param_value: float = 0.0

var player_near: bool = false

func _ready() -> void:
	interaction_area.body_entered.connect(_on_body_entered)
	interaction_area.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		parent.set_parameter("housecloseness", param_value)


func _on_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		player_near = false
