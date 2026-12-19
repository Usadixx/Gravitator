extends Node
class_name State

@warning_ignore("unused_signal")
signal transition_to(string : String)

var machine : StateMachine
var character : Character
var animator : AnimatedSprite2D

func enter() -> void: pass
func exit() -> void: pass
func update(_delta : float) -> void: pass
func physics_process(_delta: float) -> void: pass
func handle_input(_event : InputEvent) -> void: pass
