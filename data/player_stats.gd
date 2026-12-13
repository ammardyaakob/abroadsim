# res://data/player_stats.gd
class_name PlayerStats
extends Resource

signal stats_changed

@export var study_score: int = 0:
	set(value):
		study_score = clamp(value, 0, 100)
		stats_changed.emit()

@export var social_score: int = 0:
	set(value):
		social_score = clamp(value, 0, 100)
		stats_changed.emit()

@export var happiness: int = 0:
	set(value):
		happiness = clamp(value, 0, 100)
		stats_changed.emit()

@export var hunger: float = 80.0:
	set(value):
		hunger = clamp(value, 0.0, 100.0)
		stats_changed.emit()

@export var rest: float = 80.0:
	set(value):
		rest = clamp(value, 0.0, 100.0)
		stats_changed.emit()

@export var hygiene: float = 80.0:
	set(value):
		hygiene = clamp(value, 0.0, 100.0)
		stats_changed.emit()

@export var money: float = 250.0:
	set(value):
		money = max(0.0, value) # Money can't go below 0, but can exceed 100
		stats_changed.emit()
