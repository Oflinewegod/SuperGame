class_name PlayerWalk
extends PlayerState

func enter():
	dir = 0
	
	
func update(_delta: float):
	if !Input.is_action_pressed('left') and !Input.is_action_pressed('right') and (player.velocity.x==0):
		transition.emit(self, 'idle')
	elif Input.is_action_just_pressed('space'):
		transition.emit(self, 'jump')
	elif !cast.is_colliding():
		transition.emit(self, 'fall')

func physicsUpdate(_delta: float):
	#Determine player direction
	if Input.is_action_just_pressed("right"):
		dir = 1
	elif Input.is_action_just_pressed("left"):
		dir = -1
	if Input.is_action_pressed("left"):
		dir = -1
	elif Input.is_action_pressed("right"):
		dir = 1
	else:
		if dir: dir = 0
		
	player.velocity.x = dir*300
		
