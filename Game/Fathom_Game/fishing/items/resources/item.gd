class_name Item
extends Resource
## Represents an item the player can fish up and add to their inventory


## items come in one of three types
## Fish can be eaten, sold or used as bait
## Oddities cannot be eaten, but can be sold or used as bait
## Evidence is not added to the inventory at all
enum ItemType {
	Fish,
	Oddity,
	Evidence,
}

## there are three rarities of items that can spawn
## they are listed below in order of scarcity
## items of higher rarities relieve more mood when eaten, 
## but are harder to catch
enum ItemRarity {
	Common,
	Rare,
	Epic,
}

## each item also has a variety of flavor tags
## that they prefer and that they possess
## using a item as bait that possesses the flavors
## that the item you are trying to catch perfers will make the
## reeling minigame easier
enum FlavorTags {
	Salty,
	Sweet,
	Nutty,
	Rich,
	Flaky,
	Metallic,
	Smoky,
	Rancid,
	Meaty,
	Innocent,
	Wicked,
	Familiar,
	Chewy,
	Plain
}

## each item can be sold for some amount of coins
## based on its rarity
const BASE_PRICE := {
		ItemRarity.Common: 5,
		ItemRarity.Rare: 15,
		ItemRarity.Epic: 40,
}

@export var name: String
@export var description: String
@export var icon: Texture2D
@export var type: ItemType
@export var rarity: ItemRarity

# effects how fast the bar moves in the quick-time minigame
# should be between 120 and 250
@export var speed: float

# effects how large the green bar is in the quick-time minigame
# measured in inches
@export var size: int

# its how much mood the player regains upon eating this item,
# or how much the player loses upon gaining this if this item is Evidence
# should be between 2 and 18
@export var happiness: float


@export var tastes: Array[FlavorTags]  #what this item tastes like
@export var preferences: Array[FlavorTags]  #what this item likes to eat

func _init(p_name:String = "", p_description:String = "", p_icon:Texture2D = null, p_type:ItemType = ItemType.Fish, p_rarity:ItemRarity = ItemRarity.Common, p_speed:float = 200, p_size:int = 30, p_happiness:float = 1, p_tastes:Array[FlavorTags] = [], p_preferences:Array[FlavorTags] = []) -> void:
	name = p_name
	description = p_description
	icon = p_icon
	type = p_type
	rarity = p_rarity
	speed = p_speed
	size = p_size
	happiness = p_happiness
	tastes = p_tastes
	preferences = p_preferences

func get_sell_price() -> int:
	return BASE_PRICE[rarity]
