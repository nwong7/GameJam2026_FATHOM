extends RigidBody2D

@export var bounciness: float = 0.6

@onready var node_2d: ReelingGameMain = $"../.."

func _ready() -> void:
	var mat := PhysicsMaterial.new()
	mat.bounce = bounciness
	physics_material_override = mat

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("reeling_game"):
		if node_2d.is_active:
			apply_impulse(Vector2(0,-400))
