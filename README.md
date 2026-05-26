# ProcGen Test

A procedural dungeon generator for a 2D platformer, built with Godot 4.6.

## Overview

The game generates a dungeon by placing rooms on a 12x12 grid. Each room defines which directions it can connect to its neighbors, and the generator expands outward from a starting room by picking random valid positions. The player navigates the resulting dungeon as a side-scrolling platformer.

## How the Dungeon Generator Works

The generation happens in three phases inside `dungeon.gd`, all triggered on `_ready()`:

### 1. Grid Creation

A 12x12 2D array is initialized with `null` in every cell. Each cell represents one potential room slot.

### 2. Room Placement

The start room is placed at the center of the grid `(6, 6)`. From there, rooms are placed one at a time:

1. Pick a random position from the list of already-placed rooms.
2. Roll for room type — 20% chance of a **double-height room** (`main_room`), 80% chance of a **default room**.
3. Instantiate the room to read its allowed connection directions from the `metadata/connections` vector array on its `DefaultRoom` child node.
4. Shuffle those directions and try each one. The first direction that leads to an empty, in-bounds cell wins.
5. For double-height rooms, the cell directly below is also checked and marked `"RESERVED"` to prevent overlap.
6. Repeat for `room_count` iterations (default: 30).

After the loop, the **boss room** is placed at the bottom-right corner `(11, 11)`.

### 3. Room Spawning

The generator walks every cell in the grid. Any cell containing a scene reference (i.e., not `null` or `"RESERVED"`) is instantiated and positioned at `Vector2(x * 20, y * 20)` in world space.

### Room Connection Directions

Each room scene defines which grid directions it supports via `metadata/connections` — an array of `Vector2` values:

| Direction | Vector |
|-----------|--------|
| Left | `(-1, 0)` |
| Right | `(1, 0)` |
| Down-left | `(-1, 1)` |
| Down-right | `(1, 1)` |

The generator currently only expands **left and right** (up/down directions are commented out in the code). Rooms advertise their own subset of these — for example, the boss room only connects from the left `(-1, 0)`.

## Room Types

All rooms inherit from a shared base scene (`sample.tscn`) which provides background and terrain tilemap layers using the Kenney Pixel Platformer tile sets.

| Room | Scene | Connections | Notes |
|------|-------|-------------|-------|
| Start | `start_room.tscn` | Left, Right, Down-left, Down-right | Placed at grid center `(6, 6)` |
| Default | `default_room.tscn` | Left, Right | Standard single-height room |
| Main | `main_room.tscn` | Left, Right, Down-left | Double-height — reserves the cell below |
| Other | `other_room.tscn` | Left, Right | Alternative single-height room |
| Boss | `boss_room.tscn` | Left | Placed at `(11, 11)`, entry from left only |

## Player

The player (`player/player.tscn`) is a `CharacterBody2D` using the **Platformer Controller** addon, which provides:

- Variable-height jumping (tap vs. hold)
- Double jump support (configurable via `max_jump_amount`)
- Coyote time (jump briefly after walking off a ledge)
- Jump buffering (press jump just before landing)
- Friction-based horizontal movement

Two child scripts add behavior:

- **`animations.gd`** — plays walk/idle/jump animations on the `AnimatedSprite2D` based on input and ground state.
- **`wrap.gd`** — teleports the player to the opposite side of the world when crossing the left (-251) or right (1315) boundary.

The player's camera has vertical limits (0–270) with position smoothing.

## Other Scenes

| Scene | Purpose |
|-------|---------|
| `door.tscn` | An `Area2D` with a 34x59 collision rectangle, intended for room transitions |
| `exit_marker.tscn` | A `Marker2D` used to mark exit positions within rooms |

## Addons

| Addon | Description |
|-------|-------------|
| `platformer controller/` | Physics-based 2D character controller with calculated gravity, jump velocity, and double jump |
| `fullscreen on input/` | Toggles fullscreen when an input action is pressed (default: `toggle_fullscreen`) |
| `quit on input/` | Quits the game when an input action is pressed (default: `quit_game`) |
| `kenney pixel platformer/` | CC0 pixel art asset pack — character sprites, tiles, backgrounds, and tilemap atlases |

## Project Structure

```
procgen-test/
├── dungeon.gd              # Procedural dungeon generator
├── connections.gd           # Resource class: Array[Vector2] of allowed directions
├── sample.gd                # Base room script (holds Connections resource)
├── sample.tscn              # Base room scene (background + terrain tilemaps)
├── Dungeon.tscn             # Main scene (runs dungeon.gd)
├── start_room.tscn          # Starting room
├── default_room.tscn        # Standard room
├── main_room.tscn           # Double-height room
├── other_room.tscn          # Alternative room
├── boss_room.tscn           # Boss room
├── door.tscn                # Door area trigger
├── exit_marker.tscn         # Exit position marker
├── player/
│   ├── player.tscn          # Player character scene
│   ├── animations.gd        # Sprite animation controller
│   ├── wrap.gd              # World-boundary wrapping
│   └── player_frames.tres   # Sprite animation frames
└── addons/
    ├── platformer controller/
    ├── fullscreen on input/
    ├── quit on input/
    └── kenney pixel platformer/
```

## Running

Open the project in Godot 4.6 and run `Dungeon.tscn` (the main scene).

## License

See `LICENSE` for details. The Kenney Pixel Platformer assets are CC0 (public domain).
