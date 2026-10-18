extends Control

@onready var text_length = $RichTextLabel.text.length()

var dialog = [ # ENTER YOUR LINES OF DIALOGUE HERE!!!
	"Are ebbs and flows obsidian abyssal mirrored in the sky?",
	"Can you fathom what the fathoms' blackened chasms have to hide beneath the brine?",
	"[shake rate=20.0 level=10]DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN DROWN[/shake]"
]

var dialog_index = 0
var finished = false
# CHANGE CHARACTERS PER SECOND HERE
var characters_per_second = 30.0
var active_tween: Tween

func _ready():
	load_dialog()

func _process(delta):
	if active_tween and active_tween.is_running():
		if Input.is_key_pressed(KEY_SHIFT):
			active_tween.set_speed_scale(3.0)
		elif Input.is_key_pressed(KEY_CTRL):
			active_tween.set_speed_scale(10.0)
		else:
			active_tween.set_speed_scale(1.0)
	
	if Input.is_action_just_pressed("ui_accept"):
		load_dialog()

func load_dialog():
	if active_tween and active_tween.is_running():
		active_tween.kill()

	if dialog_index < dialog.size():
		#print(
		#	"OLD DIALOG BOX WRITING TEXT | NODE: ",
		#	get_path(),
		#	" | LABEL ID: ",
		#	$RichTextLabel.get_instance_id(),
		#	" | LINE: ",
		#	dialog_index
		#)
		$RichTextLabel.text = dialog[dialog_index]
		$RichTextLabel.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
		$RichTextLabel.visible_characters = 0
		
		var text_length = $RichTextLabel.get_total_character_count()
		if text_length == 0:
			text_length = 1
		
		var dialogue_duration = float(text_length) / characters_per_second

		active_tween = create_tween()
		active_tween.tween_property($RichTextLabel, "visible_characters", text_length, dialogue_duration) \
			.set_trans(Tween.TRANS_LINEAR)\
			.set_ease(Tween.EASE_IN_OUT)
	else:
		SignalBus.dialogue_finished.emit()
		queue_free()
	dialog_index += 1
