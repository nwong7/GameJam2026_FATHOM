class_name DetectiveEvidenceDatabase
extends Node
## A global database of the Evidence objects for each puzzle
## Evidence will be spawned in the order it is listed

# refs to evidence icons
const POSTER = preload("uid://bdkf0fgaypgo7")
const GARBAGE = preload("uid://dq5wh0v6k3b40")
const KNIFE = preload("uid://bp0adn3x0qmyo")
const HANGER = preload("uid://iabtdhcug6yc")

# refs to evidence description screen background images
const POSTER_B = preload("uid://do1mv4cpwy1yy")
const GARBAGE_B = preload("uid://ddhsf2bb1jxby")
const HANGER_B = preload("uid://cj6ybkm0wfaf")
const KNIFE_B = preload("uid://dmya1cg1emlsq")

# tracks the number of evidence collected
# so the correct evidence can be spawned with a sparkle
var num_evidence_collected: int = 0

# holds a ref to the database of the puzzle currently being worked on
var current_puzzle_database: Array

# Evidence for the first puzzle:
# "------ ------ went to ------ ------ and was never heard from again."
var puzzle_1_database: Array[Evidence] = [
	Evidence.new(
		"Missing Person Poster", 
		"A poster smeared and torn by the uncaring waves.
It depicts a missing person by the name of [color=DARK_RED]Shawn[/color].
He was last seen in August.
Everything else on the page is ruined beyond recognition.", 
		POSTER, POSTER_B, [Clue.new("shawn", Clue.ClueType.Name)]
	),
	Evidence.new(
		"Old Garbage", 
		"A soggy plastic bag filled with rotten trash.
It holds all manner of dismal delights, from spoiled take-out to a rather nice looking watch.
The only thing of real interest seems to be an incredible number of paper cups from [color=SKY_BLUE]Beach Mist[/color] Cafe.", 
		GARBAGE, GARBAGE_B, [Clue.new("beach", Clue.ClueType.Basic), Clue.new("mist", Clue.ClueType.Basic)]
	),
	Evidence.new(
		"Twisted Hanger", 
		"A simple wire coat hanger that's been partially undone.
One end is jagged and geometric, like a key that would fit in an old lock.
There's a small label on it, asking that if found, this be returned to the [color=SKY_BLUE]Lethe[/color] Inn.", 
		HANGER, HANGER_B, [Clue.new("lethe", Clue.ClueType.Basic)]
	),
	Evidence.new(
		"Stained Knife", 
		"An ornate knife.
It looks impractical for actual combat.  
Perhaps it serves a more ceremonial purpose.
Words are inscribed along the underside of the handle:
'So we see another [color=DARK_RED]Morrow[/color]'", 
		KNIFE, KNIFE_B, [Clue.new("morrow", Clue.ClueType.Name)]
	),
]

## Unfinished database for an additional puzzle
## Not used in the final game
var puzzle_2_database: Array[Evidence] = [
	Evidence.new(
		"The Lethe Ledger", 
		"An old copy of the local newspaper.
The headline reads '[color=DARK_RED]Morrow[/color] Manhunt Continues Cluelessly.
The finer text has been blurred by the waves.
Everything else on the page is ruined beyond recognition.", 
		POSTER, POSTER_B, [Clue.new("morrow", Clue.ClueType.Name), Clue.new("fortune", Clue.ClueType.Basic)]
	),
	Evidence.new(
		"Old Garbage", 
		"A soggy plastic bag filled with rotten trash.
It holds all manner of dismal delights, from spoiled take-out to a rather nice looking watch.
The only thing of real interest seems to be an incredible number of paper cups from [color=SKY_BLUE]Lethe Beach[/color] Cafe.", 
		GARBAGE, GARBAGE_B, [Clue.new("lethe", Clue.ClueType.Basic), Clue.new("beach", Clue.ClueType.Basic)]
	),
	Evidence.new(
		"Wedding Ring", 
		"A worn ring of silver and diamond, typically exchanged from one [color=SKY_BLUE]spouse[/color] to another.
Enscribed along the inside are the characters 'S + A'", 
		KNIFE, KNIFE_B, [Clue.new("spouse", Clue.ClueType.Basic)]
	),
]
