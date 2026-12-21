# game_manager.gd
extends Node

# Enums declared before typed variables that use them
enum TimeOfDay { EARLY_MORNING, MORNING, LUNCH, AFTERNOON, EVENING, NIGHT, LATE_NIGHT }
enum DayOfWeek { MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY }
enum Action {
	NONE,
	SKIP_FREE_TIME,
	ATTEND_LECTURE,
	EAT,
	SHOWER,
	STUDY,
	SLEEP,
	GO_OUT
}

var stats: PlayerStats = PlayerStats.new()
var bg_input_blocked: bool = false

# An array matching the exact order of your TimeOfDay enum
var time_labels: Array[String] = [
	"Early Morning",
	"Morning",
	"Lunch",
	"Afternoon",
	"Evening",
	"Night",
	"Late Night"
]

var day_labels: Array[String] = [
	"Monday",
	"Tuesday",
	"Wednesday",
	"Thursday",
	"Friday",
	"Saturday",
	"Sunday"
]

# Friends & Attendance
var friend_count: int = 2
var friendship_health: float = 1.0 # Multiplier (0.5 to 1.5)
var skips_count: int = 0
var max_skips_allowed: int = 5 # before getting deported

var pending_actions: Array[Action] = []

# Time System State
var current_time: TimeOfDay = TimeOfDay.EARLY_MORNING
var current_day: int = 1
var current_week: int = 1
var current_day_of_week: DayOfWeek = DayOfWeek.MONDAY
var is_deported: bool = false

# Signal to update UI automatically whenever stats shift
signal stats_changed
signal time_changed

# Dialogue Signal
signal dialogue_free_time_start
signal dialogue_main_start

func _ready() -> void:
	stats.stats_changed.connect(_on_stats_changed)

func _on_stats_changed() -> void:
	stats_changed.emit()

## FUNCTIONS ##

func update_stat(stat_name: String, amount: float) -> void:
	var current_val = stats.get(stat_name)
	if current_val == null:
		push_warning("Invalid stat name: " + stat_name)
		return
	if current_val is int:
		stats.set(stat_name, int(current_val + amount))
	else:
		stats.set(stat_name, float(current_val) + amount)

func advance_time_slot() -> void:
	# Base per-slot drain
	stats.hygiene -= 10.0
	stats.hunger -= 10.0
	stats.rest -= 10.0

	# Apply effects for all actions queued during the *current* time slot
	for action: Action in pending_actions:
		_apply_action_effects(action, current_time)
	pending_actions.clear()

	if skips_count >= max_skips_allowed:
		#trigger_deportation_ending()
		return

	# Increment time slot
	if current_time == TimeOfDay.LATE_NIGHT:
		current_time = TimeOfDay.EARLY_MORNING
		current_day += 1
		# Increment day of week, wrapping to Monday after Sunday
		current_day_of_week += 1
		if current_day_of_week > DayOfWeek.SUNDAY:
			current_day_of_week = DayOfWeek.MONDAY
		if current_day > 7:
			current_week += 1
			current_day = 1
		update_daily_happiness() # Recalculate wellbeing each new day
	else:
		current_time = (current_time + 1) as TimeOfDay
	time_changed.emit()

func _apply_action_effects(action: Action, slot: TimeOfDay) -> void:
	var action_effects_data = load("res://data/action_values.gd")
	if action == Action.NONE:
		return
	
	if not action_effects_data.TABLE.has(action):
		return

	var slot_map: Dictionary = action_effects_data.TABLE[action]
	if not slot_map.has(slot):
		return

	var effects: Dictionary = slot_map[slot]
	for stat_name: String in effects.keys():
		var delta: float = float(effects[stat_name])
		var current_val = stats.get(stat_name)
		if current_val == null:
			push_warning("Invalid stat name in ActionEffectsData: " + stat_name)
			continue
		if current_val is int:
			stats.set(stat_name, int(current_val + delta))
		else:
			stats.set(stat_name, float(current_val) + delta)

func update_daily_happiness() -> void:
	# Happiness recalculation based on your rules
	var daily_wellbeing = (stats.rest + stats.hunger + stats.hygiene) / 3.0 / 100.0 * 4.0
	# 75% average, 3 points.
	stats.happiness += int(daily_wellbeing * (1.0 + (friend_count * 0.05))) # friendship boost

func change_scene(pathToScene: String) -> void:
	get_tree().change_scene_to_file(pathToScene)

func add_pending_action(action: Action) -> void:
	pending_actions.append(action)

## DEBUG
func set_time_slot(timeOfDay: TimeOfDay) -> void:
	current_time = timeOfDay
	time_changed.emit()
