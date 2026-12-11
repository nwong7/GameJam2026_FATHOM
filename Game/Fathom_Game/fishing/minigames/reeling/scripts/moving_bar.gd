class_name FishingQTEMovingBar
extends ColorRect

# Bar Speed: determines speed of moving bar, replace 200 with actual fish/item attribute when ready
@export var bar_speed:float = 200
@onready var target: FishingQTETarget = $"../Target"
@onready var background: NinePatchRect = $"../Background"
@onready var hardik_fishing: Node2D = $"../.."
@onready var reeling_game: ReelingGameMain = $"../../../ReelingGame"
@onready var wait_timer: Timer = $"../../WaitTime"
@onready var short_delay: Timer = $"../../ShortDelay"
@onready var rod: Rod = $"../../../../Rod"

# Initialize direction for moving bar
var direction:int = 1

# Set boundaries for moving bar
var qte_bar_min_y:float = 0
var qte_bar_max_y:float = 400 - size.y

var stop:bool = false
var can_click:bool = false
var was_cast_good:bool = false
var item_trying_to_catch:Item
	
@warning_ignore("unused_signal")
signal begin(item:Item)

#enemy logic
signal enemy_qte_finished(success: bool)
var is_enemy_qte: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hardik_fishing.visible = false
			


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if stop:
		return
		
	if Input.is_action_just_pressed("casting_game") and can_click:
		stop = true
		determine_result()
		
	# Bar starts on top and moves down
	position.y += bar_speed * direction * delta
	
	# If bar hits edge, move the other direction
	if position.y < qte_bar_min_y:
		position.y = qte_bar_min_y
		direction = 1
	elif position.y > qte_bar_max_y:
		position.y = qte_bar_max_y
		direction = -1

func determine_result() -> void:

	var target_area_min = target.global_position.y
	var target_area_max = target.global_position.y + target.fish_item_catch_size
	
	if global_position.y <= target_area_max and global_position.y >= target_area_min:
		_play($"../../Audio/Success")
		was_cast_good = true
	else:
		_play($"../../Audio/Fail")
		was_cast_good = false
		
	wait_timer.start()
	

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()


func _on_begin(item:Item) -> void:
	FishingManager.set_state(FishingManager.State.QTE)
	is_enemy_qte = false #Enemy logic
	was_cast_good = false  # don't reuse the previous attempt's result
	can_click = false
	target.fish_item_catch_size = clamp(item.size, 10, 40)
	if item.rarity == Item.ItemRarity.Common:
		target.fish_item_catch_size += 7
	elif item.rarity == Item.ItemRarity.Rare:
		target.fish_item_catch_size += 5
	target.fish_item_catch_size += rod.catch_zone_bonus

	bar_speed = item.speed * rod.bar_speed_multiplier
	item_trying_to_catch = item
	target.set_green_area()
	hardik_fishing.visible = true
	stop = false
	short_delay.start()

# ENEMY LOGIC --
#enemy logic
func begin_enemy_qte(
	enemy_bar_speed: float = 200.0,
	enemy_target_size: float = 22.0
) -> void:
	FishingManager.set_state(FishingManager.State.QTE)

	is_enemy_qte = true
	was_cast_good = false
	can_click = false

	bar_speed = enemy_bar_speed
	direction = 1
	position.y = qte_bar_min_y

	target.fish_item_catch_size = enemy_target_size
	target.set_green_area()

	hardik_fishing.visible = true
	stop = false

	short_delay.start()

#enemy edgecase
func cancel_enemy_qte() -> void:
	if not is_enemy_qte:
		return

	is_enemy_qte = false
	stop = true
	can_click = false

	wait_timer.stop()
	short_delay.stop()

	hardik_fishing.visible = false
	FishingManager.set_state(FishingManager.State.IDLE)
# --

func _on_wait_time_timeout() -> void:
	hardik_fishing.visible = false
	can_click = false
	#enemy logic
	if is_enemy_qte:
		is_enemy_qte = false
		enemy_qte_finished.emit(was_cast_good)
		return

	if was_cast_good:
		reeling_game.emit_signal("begin", item_trying_to_catch)
	else:
		rod.can_cast = true
		rod.line_2d.hide()
		FishingManager.set_state(FishingManager.State.IDLE)
		
func _on_short_delay_timeout() -> void:
	can_click = true
