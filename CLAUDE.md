# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Godot 4.8 (Forward Plus, Jolt Physics, D3D12 on Windows) prototype of a 3D hack-and-slash in greybox ("Fase 1"). All code is GDScript; there is no build step, package manager, linter or test suite for the game code.

- **Language convention:** identifiers are English, but doc comments (`##`), comments, input action names, physics layer names, resource file names and UI strings are Brazilian Portuguese. Keep new code consistent with that.
- Comments often cite a "documento de visão" (vision document: Movimentação, Game feel sections). It is not in the repo; `docs/referencias/` only holds reference images (`docs/` has `.gdignore`, so Godot skips it).
- `.editorconfig` / `.gitattributes`: UTF-8, LF line endings. `.godot/` is ignored.

## Running

- Open the folder in the Godot 4.8 editor and press F5 (main scene `res://main.tscn`). Godot is not on PATH here; if a binary is available, `godot --path .` runs the game and `godot --path . --editor` opens the editor.
- In game: `reiniciar` reloads the level, `alternar_filtro` cycles the retro filter resolution.
- `addons/godot_ai/` is a vendored third-party MCP plugin (Godot AI, MIT), enabled as an editor plugin and adding the `_mcp_game_helper` autoload. It lets MCP clients drive a live editor (inspect/edit scenes, run the game, read logs). Don't modify it as part of game work.

## Architecture

**Scene/render pipeline (`main.gd`, `main.tscn`).** `Main` instantiates the level (`levels/prototipo/greybox_arena.tscn`) inside a `SubViewport` held by a `SubViewportContainer` (`RetroScreen`) with `stretch_shrink` 3/2/1 and the `shaders/retro_post.gdshader` (color quantization + dithering). The HUD is a `CanvasLayer` outside the viewport, at native resolution. Reloading the level calls `Juice.reset()` and `AttackTokens.clear()` first, then rebinds the HUD to the node in group `player`.

**Autoloads (`autoload/`).**
- `Juice`: all game feel: global hit-stop via `Engine.time_scale` (with optional slow-mo), camera trauma, FOV kick, gamepad rumble, accessibility scales. `Juice.impact(attack, attacker, target, point, color)` is the single impact recipe both player and enemies call when a hit lands.
- `Audio`: fire-and-forget SFX on bus `Efeitos` with ±5% pitch variation.
- `AttackTokens`: limits how many enemies may attack at once (`max_melee`); enemies `request`/`release` a token.

**Combat is data-driven.** `AttackData` (`combat/attack_data.gd`) is a `Resource` with every number for one attack: timing (startup/active/recovery/combo window), lunge, hitbox size/offset, damage/stun/knockback/launch, and all feel parameters (hitstop, shake, trauma, sparks, rumble, sounds). Combos are linked lists via `next_light`, `next_heavy`, `next_light_after_pause`. `WeaponData` holds the chain entry points (light/heavy start, launcher from slide, air light, air heavy/slam, special). Tuning an attack means editing `.tres` files under `combat/armas/`, `combat/ataques/`, `combat/inimigos/`, not code.

**Hit detection.** `Hitbox` does not use `Area3D` signals: while active it runs `intersect_shape` against `Layers.HURTBOX` each frame via `sweep()`, which the owner calls only when not frozen. This makes hits register on the frame they turn on and respect local hit-stop. `Hurtbox.receive()` forwards to `get_parent().take_hit(attack, source, direction) -> bool`. Teams: 0 = player, 1 = enemies; same-team hits are ignored.

**Characters.** `CombatBody` (`characters/combat_body.gd`, extends `CharacterBody3D`) is the base for player and enemies: team, local hit-stop (`freeze`/`tick_freeze`, which `_physics_process` must check first), flash/tint overlay materials, visual shake and squash. Required scene layout: `Facing` (rotates to face), `Facing/Visual` (meshes; shake/squash only touch this), `Facing/Hitbox`, `Hurtbox`.
- `Player` (`characters/player/player.gd`): single-script state machine (MOVE, DASH, SLIDE, ATTACK, PARRY, HURT, DEAD), deliberately kept in one file while the prototype changes. The input buffer is read even during hit-stop. Movement params are `@export`ed for in-inspector tuning; jump velocity/gravity derive from `jump_height` and `time_to_apex`. Emits `health_changed`, `energy_changed`, `weapon_changed`, `damaged`, `died` for the HUD/Main.
- `Enemy` (`characters/enemies/enemy.gd`): state machine (IDLE, CHASE, CIRCLE, TELEGRAPH, ATTACK, RECOVER, HITSTUN, STUNNED, DEAD). Attacks are always telegraphed with a cyan tint. Stun meter, super armor (broken by attacks with stun ≥ `HEAVY_STUN`), wall bounce, parry reaction. `training_dummy.tscn` is the same script with `ai_enabled = false` and `immortal = true`.

**Physics layers.** Use the named constants in `combat/layers.gd` (`Layers.MUNDO`, `PROTAGONISTA`, `INIMIGOS`, `HITBOX_JOGADOR`, `HITBOX_INIMIGO`, `HURTBOX`, `ZONAS_CAMERA`), which mirror the layer names in `project.godot`. Scripts set their own layers/masks in `_ready()`.

**Camera.** The player never rotates the camera. `CameraRig` is the only real `Camera3D`; `VirtualCamera` nodes (`@tool`, previewable in the editor) are authored shots that are never current. `CameraZone` areas (group `camera_zones`) select the highest-`priority` virtual camera containing the player, else `default_camera`; the rig blends between shots and applies `Juice` shake via `h_offset`/`v_offset`/roll, in real time so it continues during global hit-stop.

**Groups used for lookup:** `player`, `enemies`, `camera_zones`. The level script (`greybox_arena.gd`) triggers slow-mo when the last non-immortal enemy within `GROUP_RADIUS` dies.
