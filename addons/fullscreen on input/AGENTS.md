<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# fullscreen on input

## Purpose
A drag-and-drop Godot node that toggles between fullscreen and windowed mode when a configured input action is pressed.

## Key Files

| File | Description |
|------|-------------|
| `fullscreen_on_input.gd` | Listens for input action and toggles `DisplayServer` window mode |
| `fullscreen_on_input.tscn` | Scene file for adding as a child node |

## For AI Agents

### Working In This Directory
- The input action name defaults to `"toggle_fullscreen"` and is configurable via `@export`.
- Uses `DisplayServer.window_get_mode()` / `window_set_mode()` for fullscreen toggling.
- Add the scene as a child node to any scene that needs fullscreen support.

## Dependencies

### External
- Godot Engine 4.6 (`DisplayServer` API)

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
