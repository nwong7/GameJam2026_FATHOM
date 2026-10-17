class_name Player
extends Character

@onready var mood_bar: Control = $"../CanvasLayer/Mood Bar/NinePatchRect/TextureProgressBar"
@onready var mood_title: Label = $"../CanvasLayer/Mood Bar/NinePatchRect/Mood Title"

signal mood_change(value:float)

var _trenches_value:float = 100
var _abyss_value:float = 60
var _midnight_value:float = 30
var _twilight_value:float = 10
var _sunlit_value:float = 0

var mood: float = 0
var previous_mood_value:float = _sunlit_value
var next_mood_value:float = _twilight_value

func _ready() -> void:
	_on_mood_change(0)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		_on_mood_change(10)

#needs to be tweaked
#idea is to have the bar empty at the start of each
#mood stage and then fill up to the next
func _on_mood_change(value: float) -> void:
	mood = clamp(mood + value, 0, 100)
	
	mood_bar.value = 100.0 * ( (mood - previous_mood_value) / (next_mood_value - previous_mood_value) )
	
	if mood == _trenches_value:
		mood_title.text = "Trenches"
	elif mood >= _abyss_value:
		mood_title.text = "Abyss"
		previous_mood_value = _abyss_value
		next_mood_value = _trenches_value
	elif mood >= _midnight_value:
		mood_title.text = "Midnight"
		previous_mood_value = _midnight_value
		next_mood_value = _abyss_value
	elif mood >= _twilight_value:
		mood_title.text = "Twilight"
		previous_mood_value = _twilight_value
		next_mood_value = _midnight_value
	else:
		mood_title.text = "Sunlit"
		previous_mood_value = _sunlit_value
		next_mood_value = _twilight_value
