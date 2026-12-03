class_name DetectiveEvidenceDatabase
extends Node

const POSTER = preload("uid://bdkf0fgaypgo7")
const GARBAGE = preload("uid://dq5wh0v6k3b40")
const KNIFE = preload("uid://bp0adn3x0qmyo")

var puzzle_1_database: Array[Evidence] = [
	Evidence.new(
		"Missing Person Poster", 
		"A poster smeared and torn by the uncaring waves.
It depicts a missing person by the name of [color=DARK_RED]Shawn[/color].
He was last seen in August.
Everything else on the page is ruined beyond recognition.", 
		POSTER, [Clue.new("shawn", Clue.ClueType.Name)]
	),
	Evidence.new(
		"Old Garbage", 
		"A soggy plastic bag filled with rotten trash.
It holds all manner of dismal delights, from spoiled take-out to a rather nice looking watch.
The only thing of real interest seems to be a broken bottle from [color=SKY_BLUE]Lethe Beach[/color] brewery.", 
		GARBAGE, [Clue.new("lethe", Clue.ClueType.Basic), Clue.new("beach", Clue.ClueType.Basic)]
	),
	Evidence.new(
		"Stained Knife", 
		"An ornate knife.
It looks impracticle for actual combat.  
Perhaps it serves a more ceramonial purpose.
Words are enscribed along the underside of the handle:
'None deserve another [color=DARK_RED]Morrow[/color]'", 
		KNIFE, [Clue.new("morrow", Clue.ClueType.Name)]
	),
]
