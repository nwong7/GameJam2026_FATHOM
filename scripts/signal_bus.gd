# SignalBus.gd
extends Node

signal dialogue_finished

signal fishing_state_changed(new_state: int)

# IDLE    = free to cast / click sparkles / open inventory
# QTE     = moving-bar timing minigame (includes the short result delay)
# REELING = reeling minigame
enum FishingState { IDLE, QTE, REELING }

var fishing_state: FishingState = FishingState.IDLE

func set_fishing_state(new_state: FishingState) -> void:
	if new_state == fishing_state:
		return
	fishing_state = new_state
	fishing_state_changed.emit(new_state)

func is_fishing_idle() -> bool:
	return fishing_state == FishingState.IDLE
