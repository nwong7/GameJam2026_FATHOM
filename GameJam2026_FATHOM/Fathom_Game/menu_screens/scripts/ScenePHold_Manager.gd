extends Node

var paused_scene: Node = null
var active = false

func push_scene( play_scene: String):
	if not ResourceLoader.exists(play_scene):
		push_error("ScenePHoldManager: Scene does not exist: " + play_scene)
		return

	var packed_scene = load(play_scene)

	if packed_scene == null:
		push_error("ScenePHoldManager: Failed to load scene: " + play_scene)
		return

	var load_scene = packed_scene.instantiate()

	if load_scene == null:
		push_error("ScenePHoldManager: Failed to instantiate scene: " + play_scene)
		return
		
	paused_scene = get_tree().current_scene
	paused_scene.hide()
	paused_scene.process_mode = Node.PROCESS_MODE_DISABLED
	set_canvas_layers_visible(paused_scene, false)
	set_cameras_enabled(paused_scene, false)
	
	get_tree().root.add_child(load_scene)
	get_tree().current_scene = load_scene
	
	


func set_canvas_layers_visible(node: Node, visible: bool):
	if node is CanvasLayer:
		if visible:
			node.show()
		else:
			node.hide()

	for child in node.get_children():
		set_canvas_layers_visible(child, visible)

func set_cameras_enabled(node: Node, enable: bool):
	if node is Camera2D:
		if enable:
			node.enabled = true
		else:
			node.enabled = false
	
	for child in node.get_children():
		set_cameras_enabled(child, enable)

func pop_scene():
	var scene_to_pop = get_tree().current_scene
	scene_to_pop.queue_free()
	
	set_canvas_layers_visible(paused_scene, true)
	set_cameras_enabled(paused_scene, true)
	paused_scene.show()
	paused_scene.process_mode = Node.PROCESS_MODE_INHERIT
	get_tree().current_scene = paused_scene
	paused_scene = null
