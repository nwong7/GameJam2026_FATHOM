extends Node

const UGLY_FISH_CHADLIZABETH = preload("uid://bgpt6qc10sxpu")

var items: Array[Item] = [
	Item.new(
		"Salmon",
		"A normal, fresh salmon.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		30,
		3.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Sweet]
	),
	
	Item.new(
		"Cod",
		"A bottom-dwelling fish, with a more mild flavor.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		40,
		3.0,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
		[Item.FlavorTags.Plain]
	),
	
	Item.new(
		"Tilapia",
		"Freshwater fish that prefers shallow streams.",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		40,
		4.0,
		[Item.FlavorTags.Salty],
		[Item.FlavorTags.Sweet]
	),
	
	Item.new(
		"Chadlizabeth",
		"A sickly and mysterious looking fish.",
		UGLY_FISH_CHADLIZABETH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		50,
		4.0,
		[Item.FlavorTags.Flaky, Item.FlavorTags.Familiar],
		[Item.FlavorTags.Metallic]
	)
]
