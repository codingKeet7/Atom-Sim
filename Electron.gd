extends CharacterBody2D

var orbitRad : float = 1
var centerPos: Vector2 = Vector2.ZERO
var orbitSpeed = 10
var angle: float

func _process(delta):
	angle += orbitSpeed * delta
	var x = cos(angle) * orbitRad 
	var y = sin(angle) * orbitRad 
	
	position = Vector2(x,y)
	
