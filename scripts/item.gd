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

func _init(p_name:String, p_description:String, p_icon:Texture2D, p_type:ItemType, p_rarity:ItemRarity, p_speed:float, p_size:int, p_happiness:float, p_tastes:Array[FlavorTags], p_preferences:Array[FlavorTags]) -> void:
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
