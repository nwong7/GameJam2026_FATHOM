class_name Player
extends Character

@onready var mood_bar: Control = $"../CanvasLayer/Mood Bar/NinePatchRect/TextureProgressBar"
@onready var mood_title: Label = $"../CanvasLayer/Mood Bar/NinePatchRect/Mood Title"

const MOOD_SUNLIT:Texture2D = preload("uid://bq134mfandsru")
const MOOD_TWILIGHT:Texture2D = preload("uid://csyhp75usrlma")
const MOOD_MIDNIGHT:Texture2D = preload("uid://uw1egqj5axf2")
const MOOD_ABYSS:Texture2D = preload("uid://4is4u23q0mho")
const MOOD_TRENCHES:Texture2D = preload("uid://cir7oeb3mvmhr")


signal mood_change(value:float)
signal coins_change(value: int)

var _trenches_value:float = 100
var _abyss_value:float = 60
var _midnight_value:float = 30
var _twilight_value:float = 10
var _sunlit_value:float = 0

var mood: float = 0
var previous_mood_value:float = _sunlit_value
var next_mood_value:float = _twilight_value
var is_fishing:bool = false
var coins: int = 0

func _ready() -> void:
	_on_mood_change(0)

func _process(_delta: float) -> void:
	pass
	#if Input.is_action_just_pressed("ui_accept"):
		#_on_mood_change(2)

#idea is to have the bar empty at the start of each
#mood stage and then fill up to the next
func _on_mood_change(value: float) -> void:
	mood = clamp(mood + value, 0, 100)
	
	if mood == _trenches_value:
		mood_title.text = "Trenches"
		mood_bar.texture_under = MOOD_TRENCHES
		mood_bar.texture_progress = MOOD_TRENCHES
	elif mood >= _abyss_value:
		mood_title.text = "Abyss"
		mood_bar.texture_under = MOOD_ABYSS
		mood_bar.texture_progress = MOOD_ABYSS
		previous_mood_value = _abyss_value
		next_mood_value = _trenches_value
	elif mood >= _midnight_value:
		mood_title.text = "Midnight"
		mood_bar.texture_under = MOOD_MIDNIGHT
		mood_bar.texture_progress = MOOD_MIDNIGHT
		previous_mood_value = _midnight_value
		next_mood_value = _abyss_value
	elif mood >= _twilight_value:
		mood_title.text = "Twilight"
		mood_bar.texture_under = MOOD_TWILIGHT
		mood_bar.texture_progress = MOOD_TWILIGHT
		previous_mood_value = _twilight_value
		next_mood_value = _midnight_value
	else:
		mood_title.text = "Sunlit"
		mood_bar.texture_under = MOOD_SUNLIT
		mood_bar.texture_progress = MOOD_SUNLIT
		previous_mood_value = _sunlit_value
		next_mood_value = _twilight_value
		
	mood_bar.value = 100.0 * ( (mood - previous_mood_value) / (next_mood_value - previous_mood_value) )

func add_coins(amount: int) -> void:
	coins += amount
	coins_change.emit(coins)
