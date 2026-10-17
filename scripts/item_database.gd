extends Node

var items: Array[Item] = [
	Item.new(
		"Salmon",
		"A normal, fresh salmon.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		30,
		8.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Sweet]
	),
	Item.new(
		"Cod",
		"A bottom-dwelling fish, with a more mild flavor",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		40,
		7.0,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
		[Item.FlavorTags.Plain]
	)
	
]
