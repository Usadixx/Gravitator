extends Node
class_name StateMachine

@export var character : Character
@export var animator : AnimatedSprite2D
@export var starting_state : State

var states : Dictionary = {}
var current_state : State

## awesome

func _ready() -> void:
	await owner.ready
	for state : State in get_children():
		if state is not State: continue
		state.machine = self
		state.character = character
		state.animator = animator
		state[state.name.to_lower()] = state
		state.transition_to.connect(state_transition)
	if !starting_state: return
	starting_state.enter()
	current_state = starting_state

func _process(delta: float) -> void:
	if !current_state: return
	current_state.update(delta)

func _physics_process(delta: float) -> void:
	if !current_state: return
	current_state.physics_process(delta)

func _unhandled_input(event: InputEvent) -> void:
	if !current_state: return
	current_state.handle_input(event)

func state_transition(state : String) -> void:
	var new_state : State = states.get(state)
	if current_state == new_state: return
	if current_state: current_state.exit()
	current_state = new_state
	if current_state: current_state.enter()

## helper func (fun uncle)

func has_state(state : String):
	return states.has(state)
