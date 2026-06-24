class_name PlayerIdle
extends PlayerState
	
func enter():
	jumped = 0 #Reset jump counter
	
func update(_delta: float):
	#exit conditions
	if Input.get_axis("left","right"):
		transition.emit(self, "walk")
	elif Input.is_action_just_pressed("space"):
		transition.emit(self, "fall")
	
func physicsUpdate(_delta: float):
	player.velocity.x = 0
	player.velocity.y = 0
	
