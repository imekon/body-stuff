extends CharacterBody2D

const MOVEMENT = 500.0

func _physics_process(delta):
	var thrust = MOVEMENT * delta
	var rot = rotation_degrees
	var direction = Vector2(thrust, 0).rotated(deg_to_rad(rot))
	var collide = move_and_collide(direction)
	if collide != null:
		print("bullet hit something: ", collide.get_collider().name, ", freed")
		queue_free()
