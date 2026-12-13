# res://data/action_values.gd
extends RefCounted

# Effectiveness table:
# TABLE[Action][TimeOfDay] = { "stat_name": delta_amount, ... }
# Values are net changes applied during advance_time_slot() (after base -10 drain).
const TABLE: Dictionary = {
	GameManager.Action.SKIP_FREE_TIME: {
		# No extra stat change beyond base drain
	},
	GameManager.Action.ATTEND_LECTURE: {
		GameManager.TimeOfDay.MORNING: { "study_score": 4.0 },
		GameManager.TimeOfDay.AFTERNOON: { "study_score": 4.0 }
	},
	GameManager.Action.EAT: {
		GameManager.TimeOfDay.EARLY_MORNING: { "hunger": 20.0 }, # Light breakfast snack
		GameManager.TimeOfDay.MORNING: { "hunger": 40.0 },
		GameManager.TimeOfDay.LUNCH: { "hunger": 45.0, "happiness": 2.0 },
		GameManager.TimeOfDay.AFTERNOON: { "hunger": 30.0 },
		GameManager.TimeOfDay.EVENING: { "hunger": 40.0 },
		GameManager.TimeOfDay.NIGHT: { "hunger": 40.0 }
	},
	GameManager.Action.SHOWER: {
		GameManager.TimeOfDay.EARLY_MORNING: { "hygiene": 40.0 }, # Quick morning shower
		GameManager.TimeOfDay.MORNING: { "hygiene": 85.0 },
		GameManager.TimeOfDay.LUNCH: { "hygiene": 85.0 },
		GameManager.TimeOfDay.AFTERNOON: { "hygiene": 85.0 },
		GameManager.TimeOfDay.EVENING: { "hygiene": 85.0 },
		GameManager.TimeOfDay.NIGHT: { "hygiene": 75.0 }
	},
	GameManager.Action.STUDY: {
		GameManager.TimeOfDay.EARLY_MORNING: { "study_score": 1.0 },
		GameManager.TimeOfDay.MORNING: { "study_score": 2.0 },
		GameManager.TimeOfDay.LUNCH: { "study_score": 3.0 },
		GameManager.TimeOfDay.AFTERNOON: { "study_score": 3.0 },
		GameManager.TimeOfDay.EVENING: { "study_score": 2.0 },
		GameManager.TimeOfDay.NIGHT: { "study_score": 1.0 },
		GameManager.TimeOfDay.LATE_NIGHT: { "study_score": 1.0, "rest": -10.0 }
	},
	GameManager.Action.SLEEP: {
		GameManager.TimeOfDay.EARLY_MORNING: { "rest": 25.0 },
		GameManager.TimeOfDay.MORNING: { "rest": 30.0 },
		GameManager.TimeOfDay.LUNCH: { "rest": 25.0 },
		GameManager.TimeOfDay.AFTERNOON: { "rest": -5.0 }, # Waking up feeling worse on a fine afternoon
		GameManager.TimeOfDay.EVENING: { "rest": 30.0 },
		GameManager.TimeOfDay.NIGHT: { "rest": 45.0 },
		GameManager.TimeOfDay.LATE_NIGHT: { "rest": 35.0 }
	},
	GameManager.Action.GO_OUT: {
		GameManager.TimeOfDay.MORNING: { "happiness": 1.0 },
		GameManager.TimeOfDay.AFTERNOON: { "happiness": 1.0, "social_score": 3.0 },
		GameManager.TimeOfDay.EVENING: { "happiness": 1.0, "social_score": 3.0 },
		GameManager.TimeOfDay.NIGHT: { "happiness": 1.0, "social_score": 3.0 },
		GameManager.TimeOfDay.LATE_NIGHT: { "happiness": 3.0, "social_score": 3.0 }
	},
	GameManager.Action.ALL_NIGHTER: {
		GameManager.TimeOfDay.LATE_NIGHT: { "study_score": 2.0, "rest": -20.0, "happiness": -2.0 }
	}
}
