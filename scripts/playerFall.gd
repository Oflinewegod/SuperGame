class_name PlayerFall
extends PlayerState

func enter():
	dir = player.dir #fetch current player direction
	
	if Input.is_action_pressed("space"):
		player.velocity.y = jumpForce
		jumped += 1

func update(_delta: float):
	if cast.is_colliding():
		if Input.is_action_pressed('left') and Input.is_action_pressed('right'):
			transition.emit(self,"walk")
		else:
			transition.emit(self,"idle")

func physicsUpdate(_delta: float):
	#Apply gravity
	player.velocity.y += Global.gravity 
	
	#Jumping
	if Input.is_action_just_pressed("space"):
		match jumped:
			0: #Hasn't jumped yet
				player.velocity.y = jumpForce
				jumped = 1
			1: #Jumped once already
				player.velocity.y = jumpForce*0.75
				jumped = 2
			_: 
				pass
	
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
	
	#Update player
	player.velocity.x = dir*speed
	player.dir = dir

func exit():
	if !Input.is_action_pressed('left') and !Input.is_action_pressed('right'):
		player.velocity.x=0
	jumped = 0
