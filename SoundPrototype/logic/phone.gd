extends Area3D  # bzw. Area2D

@export var ring_event_path := "event:/PhoneLINGFmod"
@export var dial_event_path := "event:/Phone_dial"
@export var shut_event_path := "event:/ShutNew"

enum State { RINGING, DIALING, DONE }
var state := State.RINGING
var player_inside := false

var ring_event: FmodEvent
var dial_event: FmodEvent
var shut_event: FmodEvent


func _ready() -> void:
	body_entered.connect(func(body): if body.is_in_group("player"): player_inside = true)
	body_exited.connect(func(body): if body.is_in_group("player"): player_inside = false)

	# Event-Instanzen erstellen und den Klingelton direkt als Loop starten
	ring_event = FmodServer.create_event_instance(ring_event_path)
	dial_event = FmodServer.create_event_instance(dial_event_path)
	shut_event = FmodServer.create_event_instance(shut_event_path)


func _unhandled_input(event: InputEvent) -> void:
	if state == State.RINGING and player_inside and event.is_action_pressed("interact"):
		_start_dial()


func _start_dial() -> void:
	state = State.DIALING
	# Klingeln stoppen (mit Fade-out, falls im Event eingestellt)
	ring_event.stop(FmodServer.FMOD_STUDIO_STOP_ALLOWFADEOUT)
	dial_event.start()


func _process(_delta: float) -> void:
	if state == State.DIALING:
		# Prüfen, ob Phone_dial fertig abgespielt wurde
		if dial_event.get_playback_state() == FmodServer.FMOD_STUDIO_PLAYBACK_STOPPED:
			state = State.DONE
			shut_event.start()


func _exit_tree() -> void:
	# Aufräumen, sonst bleiben Instanzen im FMOD-System
	for e in [ring_event, dial_event, shut_event]:
		if e:
			e.stop(FmodServer.FMOD_STUDIO_STOP_IMMEDIATE)
			e.release()


func _on_timer_timeout() -> void:
	ring_event.start()
