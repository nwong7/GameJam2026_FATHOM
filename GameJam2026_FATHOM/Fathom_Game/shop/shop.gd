class_name Shop
extends CanvasLayer

signal closed

@onready var buy_list: ItemList = %BuyList
@onready var sell_list: ItemList = %SellList
@onready var details: RichTextLabel = %Details
@onready var coins_label: Label = %CoinsLabel
@onready var buy_button: Button = %BuyButton
@onready var sell_button: Button = %SellButton

@onready var player: Player = %Player
@onready var inventory: Inventory = %Inventory
@onready var rod: Rod = owner.get_node("Rod")

var stock: Array[ShopItem] = []


func _ready() -> void:
	visible = false
	stock = _build_stock()
	player.coins_change.connect(func(_value: int) -> void: _update_coins())


func open_shop() -> void:
	inventory.visible = false
	(owner as Main).detective_window.visible = false
	details.text = ""
	_refresh_lists()
	visible = true
	await closed


func _build_stock() -> Array[ShopItem]:
	return [
		_lure("Sugar Lure", 10, ItemDatabase.APPLE, [Item.FlavorTags.Sweet],
			"Sweet bait. Salmon, Kelpapillar and Vominion can't resist it."),
		_lure("Heirloom Lure", 15, ItemDatabase.NAIL, [Item.FlavorTags.Familiar, Item.FlavorTags.Chewy],
			"Familiar and chewy. Seer's Trout and Old Chum bite on this."),
		_lure("Tin Lure", 20, ItemDatabase.CAN, [Item.FlavorTags.Metallic, Item.FlavorTags.Wicked],
			"Metallic and wicked. Violet Bullheads and Sorta Aortas love it."),
		_lure("Ember Lure", 20, ItemDatabase.CIGGS, [Item.FlavorTags.Smoky, Item.FlavorTags.Innocent],
			"Smoky, yet innocent. Tenticlaus goes wild for it."),
		_lure("Meat Lure", 25, ItemDatabase.GUTS, [Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
			"Meaty and chewy. Things that sink to the bottom seem drawn to it..."),

		ShopItem.new("+5 Casts", "Five extra casts for the next night only. Gets pricier each time.",
			null, 15, 10, 0, ShopItem.Effect.EXTRA_CASTS, 5),
		ShopItem.new("Wider Hook", "Makes the green zone in the timing game bigger. (max 3)",
			null, 40, 30, 3, ShopItem.Effect.CATCH_ZONE, 6),
		ShopItem.new("Steady Hands", "The timing bar moves 15% slower. (max 3)",
			null, 40, 30, 3, ShopItem.Effect.SLOWER_BAR, 0.85),
		ShopItem.new("Better Reel", "Reel in faster while you're on the fish. (max 2)",
			null, 50, 40, 2, ShopItem.Effect.FASTER_REEL, 1),
	]


func _lure(lure_name: String, price: int, icon: Texture2D, tastes: Array[Item.FlavorTags], description: String) -> ShopItem:
	var bait := Item.new(lure_name, description, icon, Item.ItemType.Oddity, Item.ItemRarity.Common, 200, 6, 0, tastes, [])
	return ShopItem.new(lure_name, description, icon, price, 0, 0, ShopItem.Effect.BAIT, 0, bait)


func _apply(entry: ShopItem) -> void:
	match entry.effect:
		ShopItem.Effect.BAIT:
			inventory.new_item_added.emit(entry.bait_item.duplicate())
		ShopItem.Effect.EXTRA_CASTS:
			(owner as Main).bonus_casts += int(entry.amount)
		ShopItem.Effect.CATCH_ZONE:
			rod.catch_zone_bonus += entry.amount
		ShopItem.Effect.SLOWER_BAR:
			rod.bar_speed_multiplier *= entry.amount
		ShopItem.Effect.FASTER_REEL:
			rod.reel_bonus += entry.amount


func _refresh_lists() -> void:
	buy_list.clear()
	for entry in stock:
		var text := "%s   SOLD OUT" % entry.name if entry.is_sold_out() else "%s   %dc" % [entry.name, entry.get_price()]
		var i := buy_list.add_item(text, entry.icon)
		buy_list.set_item_tooltip_enabled(i, false)
		buy_list.set_item_disabled(i, entry.is_sold_out())

	sell_list.clear()
	for item: Item in inventory.item_array:
		var i := sell_list.add_item("%s   %dc" % [item.name, item.get_sell_price()], item.icon)
		sell_list.set_item_tooltip_enabled(i, false)

	_update_coins()
	_update_buttons()


func _update_coins() -> void:
	coins_label.text = "Coins: %d" % player.coins


func _update_buttons() -> void:
	var buy_selected := buy_list.get_selected_items()
	buy_button.disabled = buy_selected.is_empty() \
		or stock[buy_selected[0]].get_price() > player.coins
	sell_button.disabled = sell_list.get_selected_items().is_empty()


func _on_buy_list_item_selected(index: int) -> void:
	sell_list.deselect_all()
	var entry := stock[index]
	details.text = "%s\n%s" % [entry.name, entry.description]
	_update_buttons()


func _on_sell_list_item_selected(index: int) -> void:
	buy_list.deselect_all()
	var item: Item = inventory.item_array[index]
	details.text = "%s\n%s" % [item.name, item.description]
	_update_buttons()


func _on_buy_button_pressed() -> void:
	var selected := buy_list.get_selected_items()
	if selected.is_empty():
		return

	var index: int = selected[0]
	var entry := stock[index]
	if entry.is_sold_out() or not player.spend_coins(entry.get_price()):
		return

	entry.times_bought += 1
	_apply(entry)
	_refresh_lists()

	if not entry.is_sold_out():
		buy_list.select(index)
	_update_buttons()


func _on_sell_button_pressed() -> void:
	var selected := sell_list.get_selected_items()
	if selected.is_empty():
		return
	if inventory.sell_item(selected[0]):
		details.text = ""
		_refresh_lists()


func _on_done_button_pressed() -> void:
	visible = false
	closed.emit()
