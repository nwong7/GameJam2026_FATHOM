class_name Player
extends Character
## Manages the player's mood and coins


@warning_ignore("unused_signal")
signal mood_change(value:float)
signal coins_change(value: int)

const MOOD_SUNLIT:Texture2D = preload("uid://bq134mfandsru")
const MOOD_TWILIGHT:Texture2D = preload("uid://csyhp75usrlma")
const MOOD_MIDNIGHT:Texture2D = preload("uid://uw1egqj5axf2")
const MOOD_ABYSS:Texture2D = preload("uid://4is4u23q0mho")
const MOOD_TRENCHES:Texture2D = preload("uid://cir7oeb3mvmhr")

var _trenches_value:float = 100
var _abyss_value:float = 60
var _midnight_value:float = 30
var _twilight_value:float = 10
#var _sunlit_value:float = 0

var mood: float = 0
var is_fishing:bool = false
var coins: int = 0

# Sanity Bar refs
@onready var mood_bar: Control = $"../CanvasLayer/SanityBar/MainBar"
@onready var mood_title: Label = $"../CanvasLayer/SanityBar/MoodTitle"
@onready var icon: TextureRect = $"../CanvasLayer/SanityBar/Icon"
@onready var percentage: Label = $"../CanvasLayer/SanityBar/Percentage"

func _ready() -> void:
	_on_mood_change(0)

func _on_mood_change(value: float) -> void:
	mood = clamp(mood + value, 0, 100)
	
	if mood == _trenches_value:
		mood_title.text = "Trenches"
		icon.texture = MOOD_TRENCHES
	elif mood >= _abyss_value:
		mood_title.text = "Abyss"
		icon.texture = MOOD_ABYSS
	elif mood >= _midnight_value:
		mood_title.text = "Midnight"
		icon.texture = MOOD_MIDNIGHT
	elif mood >= _twilight_value:
		mood_title.text = "Twilight"
		icon.texture = MOOD_TWILIGHT
	else:
		mood_title.text = "Sunlit"
		icon.texture = MOOD_SUNLIT
		
	mood_bar.value = mood
	percentage.text = String.num(mood, 0) + "%"

func add_coins(amount: int) -> void:
	coins += amount
	coins_change.emit(coins)

func spend_coins(amount: int) -> bool:
	if amount > coins:
		return false
	add_coins(-amount)
	return true
