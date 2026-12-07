class_name AnalogClock
extends Control
# pixel art analogue clock drawn in code
# call set_time() with total minutes since midnight (ex. 22*60 + minutes_passed).

@export_range(15, 63, 2) var grid_size: int = 31 # keep odd so it is centered
@export var pixel_scale: int = 4
@export var fill_color := Color.BLACK
@export var rim_color := Color.WHITE
@export var tick_color := Color.WHITE
@export var hour_hand_color := Color.WHITE
@export var minute_hand_color := Color(1.0, 1.0, 1.0, 1.0)
@export var rim_thickness: int = 2
@export var sweep_time := 1.0 # 0 = hands snap

var _display_minutes := 0.0
var _tween: Tween

func _ready() -> void:
	custom_minimum_size = Vector2(grid_size, grid_size) * pixel_scale
	size = custom_minimum_size
	_display_minutes = float(NightManager.START_HOUR * 60)
	NightManager.time_changed.connect(_on_time_changed)

func _on_time_changed(minutes: int) -> void:
	set_time(NightManager.START_HOUR * 60 + minutes, minutes != 0)

func set_time(total_minutes: float, animate := true) -> void:
	if _tween:
		_tween.kill()
	if not animate or sweep_time <= 0.0:
		_set_display(total_minutes)
		return
	_tween = create_tween()
	_tween.tween_method(_set_display, _display_minutes, total_minutes, sweep_time)

func _set_display(value: float) -> void:
	_display_minutes = value
	queue_redraw()

func _draw() -> void:
	var c: int = floori(float(grid_size) / 2)
	var center := Vector2i(c, c)
	var r: int = c
	
	# Face + rim (pixel circle)
	for y in range(-r, r + 1):
		for x in range(-r, r + 1):
			var d: int = x * x + y * y
			if d > r * r + r:
				continue
			var inner: int = (r - rim_thickness) * (r - rim_thickness) + (r - rim_thickness)
			_px(center + Vector2i(x, y), rim_color if d > inner else fill_color)
	
	# hour ticks
	for i in 12:
		var dir := _dir(i / 12.0 * TAU)
		var major := i % 3 == 0
		var from_r: float = r - rim_thickness - (4.0 if major else 2.0)
		var to_r: float = r - rim_thickness - 1.0
		_line(center + _round(dir * from_r), center + _round(dir * to_r), tick_color)

	# hands
	var hour_angle := _display_minutes / 720.0 * TAU
	var minute_angle := _display_minutes / 60.0 * TAU
	var hour_tip := center + _round(_dir(hour_angle) * r * 0.5)
	var minute_tip := center + _round(_dir(minute_angle) * r * 0.78)
	_line(center, hour_tip, hour_hand_color, true)
	_line(center, minute_tip, minute_hand_color)
	_px(center, rim_color)

func _dir(angle: float) -> Vector2:
	return Vector2(sin(angle), -cos(angle))

func _round(v: Vector2) -> Vector2i:
	return Vector2i(roundi(v.x), roundi(v.y))

func _px(p: Vector2i, color: Color) -> void:
	draw_rect(Rect2(Vector2(p) * pixel_scale, Vector2(pixel_scale, pixel_scale)), color)

# Bresenham line; thick = also fill the neighbouring pixel for a bolder hand
func _line(a: Vector2i, b: Vector2i, color: Color, thick := false) -> void:
	var dx: int = absi(b.x - a.x)
	var dy: int = -absi(b.y - a.y)
	var sx: int = 1 if a.x < b.x else -1
	var sy: int = 1 if a.y < b.y else -1
	var steep: bool = -dy > dx
	var err: int = dx + dy
	var p := a
	while true:
		_px(p, color)
		if thick:
			_px(p + (Vector2i(1, 0) if steep else Vector2i(0, 1)), color)
		if p == b:
			break
		var e2: int = 2 * err
		if e2 >= dy:
			err += dy
			p.x += sx
		if e2 <= dx:
			err += dx
			p.y += sy
