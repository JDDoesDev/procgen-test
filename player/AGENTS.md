<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# player

## Purpose
Player character system — a `CharacterBody2D` using the platformer controller addon with animated pixel art sprites, world-boundary wrapping, and a tracking camera.

## Key Files

| File | Description |
|------|-------------|
| `player.tscn` | Player scene — CharacterBody2D with sprite, collision, camera, and child scripts |
| `animations.gd` | Drives `AnimatedSprite2D` based on movement input and ground state |
| `wrap.gd` | Teleports player to opposite side when crossing left/right world boundaries |
| `player_frames.tres` | `SpriteFrames` resource defining animation sets (idle, walk, jump) |

## For AI Agents

### Working In This Directory
- `player.tscn` uses `platformer_controller.gd` as its root script (not a local script). Animation and wrapping are attached to child nodes.
- `animations.gd` reads input actions from the parent player node (`player.input_left`, `player.input_right`) and plays the appropriate animation. `flip_h` mirrors the sprite for right-facing movement.
- `wrap.gd` uses exported `left_limit` (-251) and `right_limit` (1315) to define the wrapping boundaries. These may need adjustment when room sizes or grid layout change.
- The camera (`Camera2D`) has vertical limits (top: 0, bottom: 270) with position smoothing enabled.
- Collision shape is a 14x16.5 rectangle offset upward (-10.25 y).

### Testing Requirements
- Verify animations transition correctly: idle when still, walk when moving on ground, jump when airborne.
- Test world wrapping at both boundaries.
- Check camera follows player smoothly within vertical limits.

### Common Patterns
- Child node scripts access the parent via `@onready var player = $".."`.
- Animation names: `"idle_left"`, `"walk_left"`, `"jump_left"` (flipped horizontally for right).

## Dependencies

### Internal
- `addons/platformer controller/platformer_controller.gd` — base character controller
- `addons/kenney pixel platformer/` — character sprites used in `player_frames.tres`

### External
- Godot Engine 4.6 (`CharacterBody2D`, `AnimatedSprite2D`, `Camera2D`)

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
