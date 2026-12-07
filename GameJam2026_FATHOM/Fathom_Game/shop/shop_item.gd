class_name ShopItem
extends Resource

enum Effect {
	BAIT,
	EXTRA_CASTS,
	CATCH_ZONE,
	SLOWER_BAR,
	FASTER_REEL,
}

@export var name: String
@export_multiline var description: String
@export var icon: Texture2D
@export var price: int
@export var price_increase: int
@export var max_purchases: int
@export var effect: Effect
@export var amount: float
@export var bait_item: Item

var times_bought: int = 0

func _init(p_name:String = "", p_description:String = "", p_icon:Texture2D = null, p_price:int = 10, p_price_increase:int = 0, p_max_purchases:int = 0, p_effect:Effect = Effect.BAIT, p_amount:float = 0, p_bait_item:Item = null) -> void:
	name = p_name
	description = p_description
	icon = p_icon
	price = p_price
	price_increase = p_price_increase
	max_purchases = p_max_purchases
	effect = p_effect
	amount = p_amount
	bait_item = p_bait_item

func get_price() -> int:
	return price + price_increase * times_bought

func is_sold_out() -> bool:
	return max_purchases > 0 and times_bought >= max_purchases
