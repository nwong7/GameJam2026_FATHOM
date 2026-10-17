extends Node

#this is a temp file

#the function below will be moved to a better place once the minigame is setup

func get_catch_difficulty(fish:Item, bait:Item) -> int:
	var difficulty:int = 50
	
	#increase the difficulty dramatically if
	#we're trying to catch evidence
	if fish.type == Item.ItemType.Evidence:
		difficulty += 40
	
	#increase difficulty based on rarity of fish
	#we're trying to catch
	match fish.rarity:
		Item.ItemRarity.Rare:
			difficulty += 10
		Item.ItemRarity.Epic:
			difficulty += 20
			
	#decrease the difficulty for each flavor
	#the bait has that this fish prefers
	
	#these reductions compound
	var reduction = 5
	
	for preference in fish.preferences:
		for bait_flavor in bait.tastes:
			if preference == bait_flavor:
				difficulty -= reduction
				reduction *= 2
	
	return difficulty
