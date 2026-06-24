class_name PlayerState
extends State

const jumpForce = -600
const speed = 300

@onready var player = $"../.."
@onready var cast = $"../../RayCast2D"

var dir: int
var jumped: int = 0 #num of times jumped
