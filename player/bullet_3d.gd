extends Area3D


const SPEED = 2
const COVER = 40 

var travelled_distance = 0.0 


func _physics_process(delta):
	position += transform.basis.z *SPEED *delta
	travelled_distance += SPEED*delta
	if travelled_distance > COVER:
		queue_free()
