class_name TileGrid
extends GridContainer
## Handles creating new ClueTiles and adding them to the TileGrid

var clue_tile := preload("uid://cjx1l2rg40nxv")

func add_tile(new_clue: Clue) -> void:
	var new_tile := clue_tile.instantiate()
	new_tile.clue = new_clue
	self.add_child(new_tile)
