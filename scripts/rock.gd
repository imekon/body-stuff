extends RigidBody2D

const ACCELERATION = 100

func _ready():
	var angle = randf() * 360.0
	apply_impulse(Vector2(0, -ACCELERATION).rotated(deg_to_rad(angle)), Vector2())

func _on_body_entered(body: Node) -> void:
	print("rock ", name, " has been entered: ", body.name)
