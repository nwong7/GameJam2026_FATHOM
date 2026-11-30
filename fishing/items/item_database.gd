class_name FishingItemDatabase
extends Node

const APPLE = preload("uid://cggp7ktd03k7j")
const CAN = preload("uid://bkefhqttcn431")
const NAIL = preload("uid://cubtlqixdtdu5")
const CIGGS = preload("uid://d2ahxf8cw37d7")
const SALMON = preload("uid://c02bgobh28jgl")
const COD = preload("uid://cor76gpcsv6we")
const ALIEN = preload("uid://dkidn4k2l0img")
const CLOWNFISH = preload("uid://cxpceef71a1i")
const GUTS = preload("uid://dgsmyjt1ve1t5")
const UGLY_FISH_CHADLIZABETH = preload("uid://bgpt6qc10sxpu")
const FISHY = preload("uid://dakcs6lcjfbmp")
const BRASSOON = preload("uid://kuvnmakfkqsp")
const VOMINION = preload("uid://d058s73dtgyy8")
const TENTICLAUS = preload("uid://c4qhvc3mpxxkj")
const DROPLIT = preload("uid://ors2p5m2idcj")
const CHUDERPILLAR = preload("uid://c27s0vlu4d1il")
const FESH = preload("uid://v00hsecdpruk")
const URPLE = preload("uid://c3sdgv4xanyq6")
const SORTA = preload("uid://bx35bpcvd4vlo")

const GARBAGE = preload("uid://dq5wh0v6k3b40")
const KNIFE = preload("uid://bp0adn3x0qmyo")
const POSTER = preload("uid://bdkf0fgaypgo7")
const CLOTHING_HANGER = preload("uid://iabtdhcug6yc")
const CRACKED_VASE = preload("uid://pda3kpf7uqke")



var normal_common_item_database: Array[Item] = [
	Item.new(
		"Salmon",
		"A normal, fresh salmon.",
		SALMON,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		30,
		2.5,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Sweet]
	),
	Item.new(
		"Cod",
		"A bottom-dwelling fish, with a more mild flavor.",
		COD,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		190,
		40,
		2,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Chewy],
		[Item.FlavorTags.Plain]
	),
	Item.new(
		"Old Nail",
		"A traditional tool. Its edge is blunt with age and wear.",
		NAIL,
		Item.ItemType.Oddity,
		Item.ItemRarity.Common,
		120,
		2,
		0,
		[Item.FlavorTags.Metallic, Item.FlavorTags.Familiar],
		[],
	),
	Item.new(
		"Soda Can",
		"Someday soon, there will be as much rubbish in the sea as there are stars in the sky.",
		CAN,
		Item.ItemType.Oddity,
		Item.ItemRarity.Common,
		160,
		8,
		0,
		[Item.FlavorTags.Metallic, Item.FlavorTags.Sweet],
		[]
	),
	Item.new(
		"Rotten Apple",
		"Reminds me of the fritters Tabitha would always bring.  She hated doing coffee runs, but even she couldn't deny she was the best at it.",
		APPLE,
		Item.ItemType.Oddity,
		Item.ItemRarity.Common,
		120,
		10,
		1.0,
		[Item.FlavorTags.Rancid],
		[]
	),
]

var normal_rare_item_database: Array[Item] = [
	Item.new(
		"Clownfish",
		"Funny….. WAIT I’M FORGOT I SCARED OF CLOWNS",
		CLOWNFISH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		150,
		26,
		2.5,
		[Item.FlavorTags.Nutty],
		[Item.FlavorTags.Rancid]
	),
	Item.new(
		"Old Chum",
		"A fish only a mother could love…… Ew Ew Ew Ew Kill it Kill it Kill it",
		CLOWNFISH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		100,
		26,
		-2,
		[Item.FlavorTags.Meaty, Item.FlavorTags.Familiar, Item.FlavorTags.Rancid],
		[Item.FlavorTags.Familiar]
	)
]

var normal_epic_item_database: Array[Item] = [
	Item.new(
		"Violet Bullhead",
		"It's scales are a particularly vibrant shade",
		URPLE,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		200,
		40,
		5.0,
		[Item.FlavorTags.Sweet, Item.FlavorTags.Smoky],
		[Item.FlavorTags.Metallic]
	),
	Item.new(
		"Little Green Thing",
		"I knew it !!!!!! Aliens are real...",
		ALIEN,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		200,
		30,
		6.0,
		[Item.FlavorTags.Sweet],
		[Item.FlavorTags.Chewy, Item.FlavorTags.Meaty]
	)
]

var creepy_common_item_database: Array[Item] = [
	Item.new(
		"Brassoon",
		"A creature that closely resembles a bell that grew gills. It doesn’t seem afraid to chime in!",
		BRASSOON,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		180,
		36,
		3.0,
		[Item.FlavorTags.Metallic, Item.FlavorTags.Rich],
		[Item.FlavorTags.Salty]
	),
	Item.new(
		"Vominion",
		"An organism that resembles vomit. Its appearance unsettles me…",
		VOMINION,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		100,
		24,
		-1.0,
		[Item.FlavorTags.Rancid, Item.FlavorTags.Nutty, Item.FlavorTags.Wicked],
		[Item.FlavorTags.Salty, Item.FlavorTags.Rancid, Item.FlavorTags.Sweet, Item.FlavorTags.Meaty]
	),
	Item.new(
		"Droplit",
		"A blue teardrop-shaped fishlike creature made of water. A joke could be made, but it wouldn’t hold water!",
		DROPLIT,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		250,
		20,
		5.0,
		[Item.FlavorTags.Innocent],
		[Item.FlavorTags.Plain]
	),
	Item.new(
		"Chewhuahua",
		"A miniature shark with too many eyes. Seeing eye-to-eye would be impossible!",
		UGLY_FISH_CHADLIZABETH,
		Item.ItemType.Fish,
		Item.ItemRarity.Common,
		200,
		30,
		3.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Flaky, Item.FlavorTags.Nutty]
	),
]

var creepy_rare_item_database: Array[Item] = [
	Item.new(
		"Seer's Trout",
		"A fish exhibiting an immense amount of bioluminescence. Its future looks bright!",
		FESH,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		100,
		24,
		4.5,
		[Item.FlavorTags.Sweet],
		[Item.FlavorTags.Familiar, Item.FlavorTags.Chewy]
	),
	Item.new(
		"Kelpapillar",
		"A blue flatfish with a grassy stripe and tendrils emerging from its body. It appears quite mossed up.",
		CHUDERPILLAR,
		Item.ItemType.Fish,
		Item.ItemRarity.Rare,
		100,
		24,
		6,
		[Item.FlavorTags.Flaky, Item.FlavorTags.Plain],
		[Item.FlavorTags.Sweet]
	),
	Item.new(
		"Cigarettes",
		"Despite the ugly raccoon mascot, I still don't recognize this brand.",
		CIGGS,
		Item.ItemType.Oddity,
		Item.ItemRarity.Rare,
		205,
		50,
		8.0,
		[Item.FlavorTags.Smoky],
		[]
	),
]

var creepy_epic_item_database: Array[Item] = [
	Item.new(
		"Tenticlaus",
		"A pink, very fibrous sea creature with bulging, eerily human green eyes. A hard green formation on its head keeps it OSHA compliant.",
		TENTICLAUS,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		250,
		15,
		10.0,
		[Item.FlavorTags.Rich, Item.FlavorTags.Wicked],
		[Item.FlavorTags.Smoky, Item.FlavorTags.Innocent]
	),
	Item.new(
		"Sorta Aorta",
		"It refuses to stop moving.  Even after death, it still pulses, beating in time with the heart of the beast that killed it.",
		SORTA,
		Item.ItemType.Fish,
		Item.ItemRarity.Epic,
		150,
		40,
		8.0,
		[Item.FlavorTags.Meaty],
		[Item.FlavorTags.Metallic, Item.FlavorTags.Wicked]
	)
]

var evidence_item_database: Array[Item] = [
	Item.new(
		"The Knife",
		"A knife with a slightly rusted blade. I don’t immediately recognize it, but something about it feels familiar...",
		KNIFE,
		Item.ItemType.Evidence,
		Item.ItemRarity.Common,
		180,
		20,
		20.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Meaty]
	),
	Item.new(
		"Clothing Hanger",
		"A clothing hanger, not too sure what it’s doing all the way out here…",
		CLOTHING_HANGER,
		Item.ItemType.Evidence,
		Item.ItemRarity.Common,
		200,
		40,
		30.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Meaty]
	),
	Item.new(
		"Cracked Vase",
		"A cracked purple vase…or is it an urn?",
		CRACKED_VASE,
		Item.ItemType.Evidence,
		Item.ItemRarity.Rare,
		180,
		30,
		35.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Chewy]
	),
	Item.new(
		"Wanted Poster",
		"A wanted poster of a vaguely recognizable face, possibly my own? Can’t remember why I’D be on the poster, though...",
		POSTER,
		Item.ItemType.Evidence,
		Item.ItemRarity.Rare,
		200,
		22,
		40.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Familiar]
	),
	Item.new(
		"Garbage Bag",
		"A trash bag. Whatever it’s full of, it reeks!",
		GARBAGE,
		Item.ItemType.Evidence,
		Item.ItemRarity.Epic,
		150,
		40,
		60.0,
		[Item.FlavorTags.Wicked],
		[Item.FlavorTags.Innocent]
	),

]
