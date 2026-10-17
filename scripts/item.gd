class_name Item
extends Resource

enum ItemType {
	Fish,
	Oddity,
	Evidence,
}

enum ItemRarity {
	Familiar,
	Unfamiliar,
	Rare,
	Epic,
}

@export var name: String
@export var description: String
@export var icon: Texture2D
@export var type: ItemType
@export var rarity: ItemRarity
@export var size: int
@export var happiness: float
@export var flavor: float

func _init(p_name:String, p_description:String, p_icon:Texture2D, p_type:ItemType, p_rarity:ItemRarity, p_size:int, p_happiness:float, p_flavor:float) -> void:
	name = p_name
	description = p_description
	icon = p_icon
	type = p_type
	rarity = p_rarity
	size = p_size
	happiness = p_happiness
	flavor = p_flavor
