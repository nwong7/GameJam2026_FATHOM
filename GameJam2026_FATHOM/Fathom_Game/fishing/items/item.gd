class_name Item
extends Resource

enum ItemType {
	Fish,
	Oddity,
	Evidence,
}

enum ItemRarity {
	Common,
	Rare,
	Epic,
}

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
@export var speed: float #should be between 120 and 250
@export var size: int #measured in inches
@export var happiness: float #should be between 1 and 10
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
