extends Node2D
@export var lNode: Node2D
@export var lList: Array[Label]
@export var music: bool = true
@export var vfx: bool = false
@export var decib: float = -6
@export var bars_active: int = 6

var volume_levels = [
	-80.0,
	-30.0,
	-24.0,
	-18.0,
	-12.0,
	-8.0,
	-6.0,
	0.0,
	6.0
]
var color: Color
var dark: Color
func _ready():
	for child in lNode.get_children():
		if child is Label:
			lList.append(child)
	decib = MusicManager.base_deb
	bars_active = volume_levels.find(decib)
	color = lList[0].modulate
	dark = color * 0.6

func _process(_delta: float):
	for i in range(0, bars_active):
		lList[i].modulate = color
	for i in range(bars_active, 8):
		lList[i].modulate = dark

# shade the bar and decrease volume
func minus_bar():
	if(bars_active > 0 and bars_active <= 8):
		if(music == true):
			bars_active -= 1
			decib = volume_levels[bars_active]
			MusicManager.base_deb = decib
			MusicManager.change_volume(decib)
	
func plus_bar():
	if(bars_active >= 0 and bars_active < 8):
		if(music == true):
			bars_active += 1
			decib = volume_levels[bars_active]
			MusicManager.base_deb = decib
			MusicManager.change_volume(decib)
