extends Node

signal night_start(night: int)
signal time_changed(minutes: int)
signal night_end(night: int)
signal max_nights()

const START_HOUR := 22
const TOTAL_MINUTES := 7*60 #10pm to 5am is 7 hours
const TICK_MINUTES := 10 # 10 minutes steps
const SEC_PER_TICK := 5.0
const MAX_NIGHTS := 6

var night: int = 1
var minutes_passed : int = 0
var running := false
var _timer := Timer.new()

func _ready() -> void:
	_timer.wait_time = SEC_PER_TICK
	_timer.timeout.connect(_on_tick)
	add_child(_timer)
	
func start_night() -> void:
	if night > MAX_NIGHTS:
		stop()
		max_nights.emit()
	minutes_passed = 0
	running = true
	_timer.start()
	night_start.emit(night)
	time_changed.emit(minutes_passed)
	
func pause(paused: bool) -> void:
	_timer.paused = paused

func stop() -> void:
	running = false
	_timer.stop()

func end_night() -> void:
	if not running:
		return
	minutes_passed = TOTAL_MINUTES - TICK_MINUTES
	_on_tick()

func _on_tick() -> void:
	minutes_passed += TICK_MINUTES
	time_changed.emit(minutes_passed)
	if(minutes_passed >= TOTAL_MINUTES):
		running = false
		_timer.stop()
		night_end.emit(night)
		
func get_time() -> String:
	var total := START_HOUR * 60 + minutes_passed
	var hour := floori(total/60.0) % 24
	var minute := total % 60
	var hour12 := hour % 12
	if (hour12 == 0):
		hour12 = 12
	return "%d:%02d %s" % [hour12, minute, "AM" if hour < 12 else "PM"] 

func get_smooth_minutes() -> float:
	if not running:
		return float(minutes_passed)
	var progress := 1.0 - _timer.time_left / SEC_PER_TICK
	return minutes_passed + TICK_MINUTES * progress
