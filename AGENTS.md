<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# procgen-test

## Purpose
A procedural dungeon-generation platformer built with Godot 4.6 (GL Compatibility renderer). The dungeon generator places rooms on a 12x12 grid using adjacency-based expansion, supporting single and double-height room types. Players navigate rooms using a physics-based 2D platformer controller with pixel art from the Kenney asset pack.

## Key Files

| File | Description |
|------|-------------|
| `project.godot` | Godot project configuration (4.6, GL Compatibility) |
| `dungeon.gd` | Core procedural dungeon generation — grid creation, room placement, spawning |
| `connections.gd` | Resource class defining room connection directions as `Array[Vector2]` |
| `connections.tres` | Connections resource instance |
| `sample.gd` | Test script with exported `Connections` resource |
| `Dungeon.tscn` | Main scene — instantiates `dungeon.gd` |
| `start_room.tscn` | Starting room placed at grid center |
| `main_room.tscn` | Double-height room variant |
| `default_room.tscn` | Standard single-height room |
| `other_room.tscn` | Alternative room variant |
| `boss_room.tscn` | Boss room placed at grid corner |
| `door.tscn` | Door connector between rooms |
| `exit_marker.tscn` | Level exit point marker |
| `sample.tscn` | Test scene for sample.gd |

## Subdirectories

| Directory | Purpose |
|-----------|---------|
| `addons/` | Godot addons — input handlers and asset packs (see `addons/AGENTS.md`) |
| `player/` | Player character — controller, animations, world wrapping (see `player/AGENTS.md`) |

## For AI Agents

### Working In This Directory
- This is a Godot 4.6 project using GDScript. All scripts use typed GDScript conventions.
- The dungeon generator uses a 12x12 grid with `null` for empty cells, scene references for rooms, and `"RESERVED"` strings for blocked cells (double-height rooms).
- Room scenes define their allowed connection directions via the `Connections` resource — the dungeon generator reads these from a `$DefaultRoom` child node.
- Room positions in the world are calculated as `Vector2(x * 20, y * 20)` from grid coordinates.

### Testing Requirements
- Run the project in Godot to verify dungeon generation produces valid layouts.
- Ensure rooms don't overlap and double-height rooms have valid reserved space below.
- Check that the player can navigate between spawned rooms.

### Common Patterns
- Exported scene references (`@export var room = preload("res://room.tscn")`) for room types.
- Grid-based placement with `Vector2` positions and directional arrays.
- `Resource` subclasses (like `Connections`) for data shared across scenes.

## Dependencies

### External
- Godot Engine 4.6
- Kenney Pixel Platformer asset pack (sprites, tiles, backgrounds)

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
