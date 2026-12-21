extends Node
class_name StateMachine

@export var character : Character
@export var animator : AnimatedSprite2D
@export var starting_state : State

var states : Dictionary = {}
var current_state : State:
	set(new):
		current_state = new
		$"../Label".text = str(current_state.name)

## awesome

func _ready() -> void:
	await owner.ready
	for state : State in get_children():
		if state is not State: continue
		state.process_mode = Node.PROCESS_MODE_DISABLED
		state.transition_to.connect(state_transition)
		state.machine = self
		state.character = character
		state.animator = animator
		states[state.name.to_lower()] = state
	if !starting_state: return
	state_transition(starting_state.name)

func _process(delta: float) -> void:
	if !current_state: return
	current_state.update(delta)

func _physics_process(delta: float) -> void:
	if !current_state: return
	current_state.physics_update(delta)

func _unhandled_input(event: InputEvent) -> void:
	if !current_state: return
	current_state.handle_input(event)

func state_transition(state : String) -> void:
	var new_state : State = states.get(state.to_lower())
	if current_state: 
		current_state.exit()
		current_state.process_mode = Node.PROCESS_MODE_DISABLED
	current_state = new_state
	if current_state:
		current_state.process_mode = Node.PROCESS_MODE_INHERIT
		current_state.enter()
