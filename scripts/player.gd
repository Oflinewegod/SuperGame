extends CharacterBody2D

@onready var animate = $AnimatedSprite2D
@onready var stateMachine = $StateMachine

var dir: int = 1

func _ready() -> void:
	pass

func _process(_delta: float):
	
	#animation flip
	if dir < 0:
		animate.flip_h = true
	elif dir > 0:
		animate.flip_h = false
		
	#set animation (based on state machine)
	match stateMachine.currentState.name.to_lower():
		"idle":
			animate.play("idle")
		"walk":
			animate.play("walk")
		"fall":
			animate.play("fall")
	
	if position.y > 1000:
		position.x = 400
		position.y = 300

func _physics_process(_delta: float) -> void:
	move_and_slide()
