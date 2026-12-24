extends Node
class_name State

@export var BufferTimer : Timer
@export var Jump : State
@export var Action : State

@warning_ignore("unused_signal")
signal transition_to(string : String)

var machine : StateMachine
var character : Character
var animator : AnimatedSprite2D

func enter() -> void: pass
func exit() -> void: pass
func update(_delta : float) -> void: pass
func physics_update(_delta: float) -> void: pass
func handle_input(event : InputEvent) -> void: basic_states(event)

func basic_states(event : InputEvent):
	if Input.is_action_just_pressed("jump") and BufferTimer.is_stopped() and character.jumps == 0: BufferTimer.start()
	if event.is_action_pressed("jump") and Jump and character.jumps > 0: transition_to.emit(Jump.name)
	if event.is_action_pressed("action") and Action and character.can_punch: transition_to.emit(Action.name)

func check_floor():
	character.jumps = character.JumpAmount
	if character.is_on_floor():
		if character.dir != 0: transition_to.emit("move")
		else: transition_to.emit("idle")
	else:
		transition_to.emit("fall")
