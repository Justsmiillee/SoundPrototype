extends Node3D

const EVENT_PFAD := "event:/LowQuack"

@onready var interaktions_bereich: Area3D = $Area3D

var spieler_in_reichweite := false

func _ready() -> void:
	interaktions_bereich.body_entered.connect(_on_body_entered)
	interaktions_bereich.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		spieler_in_reichweite = true

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		spieler_in_reichweite = false

func _unhandled_input(event: InputEvent) -> void:
	if spieler_in_reichweite and event.is_action_pressed("interact"):
		quaken()

func quaken() -> void:
	# Spielt den Sound einmal ab, an der Position der Ente (3D-Positionierung)
	FmodServer.play_one_shot(EVENT_PFAD)
