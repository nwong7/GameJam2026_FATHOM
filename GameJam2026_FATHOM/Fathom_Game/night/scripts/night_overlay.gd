extends CanvasLayer

signal reset_requested

@onready var night_label: Label = $Clock/NightLabel
@onready var fade: ColorRect = $Fade
@onready var night_count: Label = $NightCount
@onready var player: Player = %Player

func _ready() -> void:
	visible = true
	fade.modulate.a = 0.0
	night_count.modulate.a = 0.0
	NightManager.night_start.connect(func(n): night_label.text = "Night %d" % n)
	NightManager.night_end.connect(_on_night_end)

func _on_night_end(finished_night: int) -> void:
	while not FishingManager.is_idle():
		await FishingManager.state_changed
	await _fade_to(1.0,1.5)
	
	var shop := get_node_or_null("%Shop") as Shop
	if shop:
		await shop.open_shop()
		
	player.emit_signal("mood_change", 3 * NightManager.night)
	if player.mood >= 100:
		return
	
	NightManager.night = finished_night +1
	reset_requested.emit() # world reset
	
	#add ability choicees here
	
	night_count.text = "Night %d" % NightManager.night
	night_count.modulate.a = 1.0
	await get_tree().create_timer(2.0).timeout
	night_count.modulate.a = 0.0
	
	NightManager.start_night()
	await _fade_to(0.0, 1.5)

func _fade_to(alpha: float, duration: float) -> void:
	var t := create_tween()
	t.tween_property(fade, "modulate:a", alpha, duration)
	await t.finished
