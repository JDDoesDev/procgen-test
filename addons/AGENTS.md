<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-05-26 | Updated: 2026-05-26 -->

# addons

## Purpose
Godot addon directory containing reusable input-handling components and the Kenney Pixel Platformer art asset pack.

## Subdirectories

| Directory | Purpose |
|-----------|---------|
| `fullscreen on input/` | Toggle fullscreen on keypress (see `fullscreen on input/AGENTS.md`) |
| `kenney pixel platformer/` | Pixel art asset pack — sprites, tiles, backgrounds (see `kenney pixel platformer/AGENTS.md`) |
| `platformer controller/` | Physics-based 2D platformer character controller (see `platformer controller/AGENTS.md`) |
| `quit on input/` | Quit game on keypress (see `quit on input/AGENTS.md`) |

## For AI Agents

### Working In This Directory
- Addons are drag-and-drop reusable components. Each addon is self-contained in its own subdirectory.
- The `platformer controller` is the most complex addon — it drives player movement physics.
- `fullscreen on input` and `quit on input` are simple input listeners meant to be added as child nodes to any scene.
- The Kenney asset pack is a third-party asset library — do not modify its contents.

### Common Patterns
- Addons use `class_name` for global registration (e.g., `PlatformerController2D`, `FullscreenOnInput`, `QuitOnInput`).
- Input actions are configurable via `@export` string properties mapped to Godot's Input Map.

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
