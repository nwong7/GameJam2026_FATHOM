class_name Rod
extends Node2D
## This class spawns the fishing line when the player casts

const casting_bound_top: float = 320
const casting_bound_bottom: float = 630
const casting_bound_left: float = 70
const casting_bound_right: float = 1120
var can_cast: bool = true

var catch_zone_bonus:float = 0
var bar_speed_multiplier:float = 1.0
var reel_bonus:float = 0

var target: Vector2
var direction:Vector2 = Vector2(1, 0)
var movement_speed:float = 800

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var line_2d: Line2D = $Line2D
@onready var string_spawn_point: Node2D = $StringSpawnPoint
@onready var string_end_point: Node2D = $StringEndPoint

func _ready() -> void:
	line_2d.add_point(line_2d.to_local(string_spawn_point.global_position))
	line_2d.add_point(line_2d.to_local(string_spawn_point.global_position))
	line_2d.hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast") and can_cast and not _mouse_over_blocker() and not _mouse_over_enemy():
		var cursor = get_global_mouse_position()
		if cursor.x >= casting_bound_left and cursor.x <= casting_bound_right and cursor.y <= casting_bound_bottom and cursor.y >= casting_bound_top:
			target = cursor
			string_end_point.global_position = string_spawn_point.global_position
			line_2d.show()
			
			$Audio/Splash.global_position = cursor
			_play($Audio/Splash)
			get_tree().current_scene.count_cast()
			
	if string_end_point.global_position.distance_to(target) <= 5:
		pass
	else:
			
		var new_direction = (target - string_end_point.global_position).normalized()
		var new_angle := direction.angle_to(new_direction)
		direction = direction.rotated(new_angle)
		string_end_point.rotation = direction.angle()
		
		var motion := direction * movement_speed * delta
		string_end_point.global_position += motion
			
		line_2d.set_point_position(1, line_2d.to_local(string_end_point.global_position))

func _mouse_over_blocker() -> bool:
	var hovered := get_viewport().gui_get_hovered_control()
	while hovered:
		if hovered.is_in_group("blocks_cast"):
			return true
		hovered = hovered.get_parent() as Control
	return false

func _mouse_over_enemy() -> bool:
	var query := PhysicsPointQueryParameters2D.new()
	query.position = get_global_mouse_position()
	query.collide_with_areas = true
	query.collide_with_bodies = false
	query.collision_mask = 0x7FFFFFFF

	var space_state := get_world_2d().direct_space_state
	var results := space_state.intersect_point(query, 16)

	for result in results:
		var collider = result.collider
		if collider is Node and collider.is_in_group("enemies"):
			return true

	return false

func _play(player:AudioStreamPlayer2D) -> void:
	if !player.playing:
		player.play()
