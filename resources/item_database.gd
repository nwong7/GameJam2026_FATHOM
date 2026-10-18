extends Node

const UGLY_FISH_CHADLIZABETH = preload("uid://bgpt6qc10sxpu")
const FISHY = preload("uid://dakcs6lcjfbmp")

var normal_common_item_database: Array[Item] = [
	Item.new(
		"Salmon",
		"A normal, fresh salmon.",
		FISHY,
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
		FISHY,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		40,
		7.0,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
		[Item.FlavorTags.Plain]
	),
]

var normal_rare_item_database: Array[Item] = [
	Item.new(
		"Bobbert",
		"Exquisite.",
		UGLY_FISH_CHADLIZABETH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		200,
		50,
		4.0,
		[Item.FlavorTags.Rancid],
		[]
	)
]

var normal_epic_item_database: Array[Item] = [
	Item.new(
		"Chadlizabeth",
		"A sickly and mysterious looking fish.",
		UGLY_FISH_CHADLIZABETH,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		200,
		50,
		4.0,
		[Item.FlavorTags.Flaky, Item.FlavorTags.Familiar],
		[Item.FlavorTags.Metallic]
	)
]

var creepy_common_item_database: Array[Item] = [
	Item.new(
		"Bloody Angler",
		"A crimson-red anglerfish bleeding from several orifices. That’s not normal…",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		30,
		8.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Meaty]
	),
]

var creepy_rare_item_database: Array[Item] = [
	Item.new(
		"Cigarettes",
		"Despite the ugly raccoon mascot, I still don't recognize this brand.",
		null,
		Item.ItemType.Oddity,
		Item.ItemRarity.Rare,
		220,
		50,
		8.0,
		[Item.FlavorTags.Smoky],
		[Item.FlavorTags.Meaty]
	),
]

var creepy_epic_item_database: Array[Item] = [
	Item.new(
		"Brain Snatcher",
		"It eats your brain or somethin...idk",
		null,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		200,
		30,
		8.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Innocent]
	),
]
