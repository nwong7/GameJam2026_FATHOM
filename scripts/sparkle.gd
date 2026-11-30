class_name Sparkle
extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hardik_fishing: FishingQTEMovingBar = $"../CanvasLayer/HardikFishing/QTE/MovingBar"
@onready var rod: Rod = $"../Rod"
@onready var lifetime: Timer = $Lifetime


var item:Item  #should be set to some fish value by code
var mouse_tollerance:float = 15

func _ready() -> void:
	lifetime.wait_time = randf_range(2, 8)
	lifetime.paused = not SignalBus.is_fishing_idle()
	SignalBus.fishing_state_changed.connect(_on_fishing_state_changed)
	
	if item.type == Item.ItemType.Evidence:
		sprite.play("evidence")
		lifetime.wait_time = 20000
	
	elif item.rarity == Item.ItemRarity.Rare:
		sprite.play("rare")
	
	elif item.rarity == Item.ItemRarity.Epic:
		sprite.play("epic")


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast"):
		var cursor = get_global_mouse_position()
		if global_position.distance_to(cursor) <= mouse_tollerance:
			hardik_fishing.emit_signal("begin", item)
			rod.can_cast = false
			queue_free()
			# Ignore sparkle clicks while a minigame is running
	if not SignalBus.is_fishing_idle():
		return


func _on_lifetime_timeout() -> void:
	queue_free()

func _on_fishing_state_changed(new_state: int) -> void:
	lifetime.paused = new_state != SignalBus.FishingState.IDLE
