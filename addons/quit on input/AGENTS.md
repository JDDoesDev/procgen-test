<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# quit on input

## Purpose
A drag-and-drop Godot node that quits the game when a configured input action is pressed.

## Key Files

| File | Description |
|------|-------------|
| `quit_on_input.gd` | Listens for input action and calls `get_tree().quit()` |
| `quit_on_input.tscn` | Scene file for adding as a child node |

## For AI Agents

### Working In This Directory
- The input action name defaults to `"quit_game"` and is configurable via `@export`.
- Add the scene as a child node to any scene that needs a quit shortcut.

## Dependencies

### External
- Godot Engine 4.6

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
