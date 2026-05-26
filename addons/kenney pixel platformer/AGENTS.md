<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# kenney pixel platformer

## Purpose
Third-party pixel art asset pack by Kenney (CC0 license). Provides sprites, tiles, backgrounds, and tilemap resources for the platformer.

## Key Files

| File | Description |
|------|-------------|
| `License.txt` | CC0 public domain license |
| `Preview.png` | Asset pack preview image |
| `SampleA.png` | Sample sprite sheet A |
| `SampleB.png` | Sample sprite sheet B |

## Subdirectories

| Directory | Purpose |
|-----------|---------|
| `background/` | 12 parallax background variants + tilemap sheets |
| `characters/` | 27 character sprite PNGs |
| `tile sets/` | Godot TileSet resources (`background_tile_set.tres`, `terrain_tile_set.tres`) |
| `tilemap/` | Packed sprite atlas PNGs for characters and tiles |
| `tiles/` | 180 individual tile sprite PNGs |

## For AI Agents

### Working In This Directory
- **Do not modify** files in this directory — it is a third-party asset pack.
- Individual sprites are in `characters/` and `tiles/`. Packed atlases are in `tilemap/`.
- The `tile sets/` directory contains Godot `.tres` TileSet resources configured for these assets.
- Reference sprites by `res://addons/kenney pixel platformer/...` paths.

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
