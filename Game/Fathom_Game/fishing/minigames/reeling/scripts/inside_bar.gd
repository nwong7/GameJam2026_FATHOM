extends RigidBody2D

@onready var node_2d: ReelingGameMain = $"../.."


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("reeling_game"):
		if node_2d.is_active:
			apply_impulse(Vector2(0,-400))
