extends Node

@export var initialState: PlayerState

var states: Dictionary = {}
var currentState

func _ready() -> void:
	for child in get_children():
		if child is PlayerState:
			states[child.name.to_lower()] = child
			child.transition.connect(onChildTransition)
			
	if initialState:
		initialState.enter()
		currentState = initialState

func _process(delta):
	if currentState:
		currentState.update(delta)

func _physics_process(delta):
	if currentState:
		currentState.physicsUpdate(delta)

func onChildTransition(state, newStateName):
	if state != currentState:
		return
		
	var newState = states.get(newStateName.to_lower())
	if !newState:
		return
		
	if currentState:
		currentState.exit()
		
	newState.enter()
	currentState = newState
	
