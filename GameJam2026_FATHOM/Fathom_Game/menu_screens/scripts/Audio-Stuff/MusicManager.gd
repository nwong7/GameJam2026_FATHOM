extends Node

var music_player 
var cur_scene
var current_music 
var music_positions = {}
var music_scene = {
	"suitsyou": ["IntroScene"],
	"sunlit": ["World", "Ending Happy"],
	"midnight": ["Ending Bad", "3d Cutscene"],
	"abyss": ["Ending Insane"]
}
var music = {
	"suitsyou": preload("uid://c6o43xjakinar"),
	"sunlit": preload("uid://bsxg5t1mmdctd"),
	"midnight": preload("uid://cdq87gsm6sm5e"),
	"abyss": preload("uid://ctb4idj72uyx8")
}
var chosen_music 
var base_deb = -6


func _ready():
	music_player = AudioStreamPlayer.new()
	music_player.volume_db = base_deb
	add_child(music_player)


# check if current scene is different 9from recorded 
# if not then ignore
# if so then plays the music of that scene 
func _process(_delta: float):
	# print(get_tree().current_scene.name)
	if(get_tree().current_scene != null):
		if(cur_scene != get_tree().current_scene.name):
			cur_scene = get_tree().current_scene.name
			for key in music_scene:
				if cur_scene in music_scene[key]:
					chosen_music = key
			if chosen_music != null:
				play_music(chosen_music)
		else: return
	
	
# doesnt stop if music is the same
# when music does change, store time stamp to play at a later date
# queue up the music and play at time stamp if time stamp is given 
func play_music(song_name: String):
	# print("play music")
	if current_music == song_name and music_player.playing:
		return
	if current_music != "" and music_player.playing:
		music_positions[current_music] = music_player.get_playback_position()
	current_music = song_name
	music_player.stream = music[song_name]
	if music_positions.has(song_name):
		music_player.play(music_positions[song_name])
	else:
		music_player.play()
	pass

# change the volume on the music
func change_volume(audio: float):
	music_player.volume_db = audio
