<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# platformer controller

## Purpose
A physics-based 2D platformer character controller (`PlatformerController2D`) extending `CharacterBody2D`. Handles movement, jumping (with variable height, double jump, coyote time, and jump buffering), gravity, and friction.

## Key Files

| File | Description |
|------|-------------|
| `platformer_controller.gd` | Full platformer controller — gravity, jump physics, coyote time, input handling |

## For AI Agents

### Working In This Directory
- The controller calculates gravity and jump velocity from exported height/duration parameters — changing one recalculates the others via setters.
- Key physics formulas: `gravity = 2h / t^2`, `jump_velocity = 2h / t`, `release_gravity = v^2 / 2h`.
- Supports configurable input actions (`input_left`, `input_right`, `input_jump`), double jumping, coyote time, and jump buffering.
- Emits `jumped(is_ground_jump)` and `hit_ground()` signals.
- The player scene (`player/player.tscn`) uses this as its base script.

### Common Patterns
- Physics properties use custom setters that recalculate dependent values when changed.
- `JumpType` enum tracks current jump state (NONE, GROUND, AIR).
- Timer nodes for coyote time and jump buffer are created programmatically in `_ready()`.

## Dependencies

### External
- Godot Engine 4.6 (`CharacterBody2D`, `move_and_slide`)

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
