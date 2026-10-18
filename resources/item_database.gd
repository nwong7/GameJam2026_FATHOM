extends Node

const UGLY_FISH_CHADLIZABETH = preload("uid://bgpt6qc10sxpu")

var item_database: Array[Item] = [
	Item.new(
		"Salmon",
		"A normal, fresh salmon.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		30,
		8.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Sweet]
	),
	Item.new(
		"Cod",
		"A bottom-dwelling fish, with a more mild flavor.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		40,
		7.0,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
		[Item.FlavorTags.Plain]
	),
	Item.new(
		"Chadlizabeth",
		"A sickly and mysterious looking fish.",
		UGLY_FISH_CHADLIZABETH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		200,
		50,
		4.0,
		[Item.FlavorTags.Flaky, Item.FlavorTags.Familiar],
		[Item.FlavorTags.Metallic]
	)
]
