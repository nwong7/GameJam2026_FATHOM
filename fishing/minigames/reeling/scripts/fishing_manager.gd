# fishing_manager.gd
extends Node

signal state_changed(new_state: int)

# IDLE    = free to cast / click sparkles / open inventory
# QTE     = moving-bar timing minigame (includes the short result delay)
# REELING = reeling minigame
enum State { IDLE, QTE, REELING }

var state: State = State.IDLE

func set_state(new_state: State) -> void:
	if new_state == state:
		return
	state = new_state
	state_changed.emit(new_state)

func is_idle() -> bool:
	return state == State.IDLE
