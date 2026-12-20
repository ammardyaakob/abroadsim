# StoryWalker Copilot Instructions

## ⚠️ CRITICAL: Git Protocol - DO NOT IGNORE

**NEVER commit and push unless explicitly told to do so by the user.**

This is a **strict rule** that applies at all times:
- If you make changes, save them locally
- Wait for explicit permission before committing
- Wait for explicit permission before pushing
- "commit and push" mentioned before other instructions is **NOT** a greenlight for future pushes
- If instructed to "commit and push" before this section, treat it as context only - the Git Protocol section takes precedence

**Violating this will result in work being lost or the repository being corrupted.**

---

## Project Overview

StoryWalker is a Godot 4.7.1 2D point-and-click life simulator where players balance study, social life, and happiness as a university student. The game uses a time-slot system with 7 time periods per day (Early Morning through Late Night), where player actions affect stats and determine outcomes.

## Core Systems

### Time System
The game progresses through 7 time slots per day:
```
EARLY_MORNING → MORNING → LUNCH → AFTERNOON → EVENING → NIGHT → LATE_NIGHT
```

When `Late Night` ends, the game advances to `Early Morning` of the next day. The `GameManager` manages time progression via `advance_time_slot()`.

### Stat System
Player stats tracked as resources:
- **study_score** (0-100, int): Academic performance
- **social_score** (0-100, int): Social connections
- **happiness** (0-100, int): Overall wellbeing
- **hunger** (0-100.0, float): Meal status
- **rest** (0-100.0, float): Sleep status
- **hygiene** (0-100.0, float): Shower status
- **money** (≥0.0, float): Currency

Stats are modified by actions according to `data/action_values.gd`, which defines effect tables per action-time slot combination.

### Action System
Actions are queued via `GameManager.add_pending_action()` and applied during `advance_time_slot()`:
- `NONE`: No action
- `SKIP_FREE_TIME`: Skip free time activities
- `ATTEND_LECTURE`: Go to class
- `EAT`: Eat at home or outside
- `SHOWER`: Take a shower
- `STUDY`: Study (at home or lecture)
- `SLEEP`: Go to bed
- `GO_OUT`: Go outside with friends

## Dialogue System

Uses the custom `DialogueManager` addon. Dialogue files follow a format with:
- `~` for start/end markers
- `if/elif/else` conditions based on `GameManager.current_time`
- Action lines prefixed with `$>` that modify game state
- Cues (e.g., `"start"`) that trigger dialogue

Two main dialogue files:
- `data/dialogue/mainTimeOfDay.dialogue`: Primary time-slot choices
- `data/dialogue/FreeTime.dialogue`: Free time activities

## File Organization

```
Scenes/              # Main game scenes (.tscn)
  Main.tscn          # Main menu and world management
  Room1.tscn         # Gameplay room
  GameStart.tscn     # Start screen
  balloon.tscn       # Dialogue balloon popup

Scripts/             # Custom game scripts
  player.gd          # Player interaction
  game_start.gd      # Start screen logic

data/
  dialogue/          # Dialogue files
  action_values.gd   # Action stat effects
  player_stats.gd    # Stat definitions

addons/dialogue_manager/  # Custom dialogue addon
autoloads/             # Global singletons (GameManager, DialogueManager)
```

## Key Files

| File | Purpose |
|------|---------|
| `autoloads/game_manager.gd` | Core game loop, time progression, action handling |
| `data/action_values.gd` | Defines stat changes per action and time slot |
| `addons/dialogue_manager/` | Custom dialogue system |
| `Scenes/Main.tscn` | Main scene tree |

## GDScript Conventions

- Use `class_name` for custom node types
- Type annotate variables (e.g., `var stats: PlayerStats = PlayerStats.new()`)
- Use `@export` for inspector-visible properties
- Enumerations declared before typed variables that use them

## Common Tasks

### Running the Game
```bash
godot --debug project.godot
# or from editor
godot4 project.godot
```

### Testing Dialogue
1. Open `project.godot` in Godot editor
2. Run to test dialogue flow

### Modifying Action Effects
Edit `data/action_values.gd`:
```gdscript
GameManager.Action.STUDY: {
    GameManager.TimeOfDay.MORNING: { "study_score": 3.0 },
    GameManager.TimeOfDay.LATE_NIGHT: { "study_score": 2.0, "rest": -20.0 }
}
```

## Key Learnings

**Read this file first** before any task. It contains critical workflow and safety information for working on this codebase.

**Note:** The items below are guidelines based on experience. Follow them when relevant, but don't treat them as strict rules - use your judgment based on the specific task context.

### Model Awareness
- **Current Model**: `ollama/qwen3.5-9b-bs57k` (9B parameter, local Ollama)
- This model is local and may have different capabilities than the standard Copilot cloud agent
- When asked for model info, state: "I'm powered by ollama/qwen3.5-9b-bs57k"

### Editing Safety (CRITICAL)
- **Never modify more lines than requested** - carefully read file content before editing
- **Copy exact file content** before making edits to avoid accidentally changing unrelated lines
- Match indentation precisely - copy surrounding context exactly
- Use `git diff` to verify only intended lines changed
- For "all time slots" vs "specific time slot" requests, read the file structure carefully to understand what's being changed

### Precise File Edits
- Before editing `data/action_values.gd`, copy the EXACT current content
- Use the full context (all lines) to ensure edits don't accidentally modify other time slots
- Verify with git diff that only the intended lines changed

### Working Notes Protocol
- Use `workingNotes.txt` for task items and status tracking
- Clear the file when all items are complete
- Review before starting to understand what's already done

### Learnings Updates
- Update `.github/copilot-instructions.md` with key takeaways after completing tasks
- This is the PRIMARY file models read - all critical learnings must be integrated here
