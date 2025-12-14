# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Godot 4.5 2D platformer game project called "Primera Prueba" built with GDScript. The project implements basic character physics with gravity, jumping, and horizontal movement.

## Running the Game

- Open `project.godot` in Godot Editor
- Press F5 or click the "Play" button to run the main scene
- Export options are available through Godot's export system

## Key Architecture

### Scene Structure
- `escenas/Ecena_Principal/` - Main game scene
- `escenas/nivel_1/` - Level 1 with platforms and boundaries
- `escenas/Personaje/` - Character controller with physics and animations
- `escenas/Bordes/` - Level boundary management
- `Prueba_fisicas/` - Physics testing scene

### Character Controller (`escenas/Personaje/personaje.gd`)
- Inherits from `CharacterBody2D`
- Physics-based movement with gravity simulation
- Jump mechanics using `ui_accept` input (Space)
- Horizontal movement with `ui_left`/`ui_right` (Arrow keys)
- State-based animations: idle, running, jumping
- Sprite flipping based on movement direction

### Physics Layers
Custom physics layers defined in project.godot:
- Layer 1: "Solido" - Ground and platforms
- Layer 2: "Daño" - Damage/hazard areas
- Layer 3: "Jugador" - Player collision layer
- Layer 4: "Recolectable" - Collectible items

### Asset Organization
- `sprites/` - Character and tileset sprites
- `Tile_sets/` - Dungeon tileset configuration
- `musica/` - Background music files
- `sonidos/` - Sound effects

## Development Notes

- The game uses Godot's built-in input actions alongside custom ones
- Rendering method: GL Compatibility
- Texture filtering is disabled for pixel art style
- Default background color is black
- Character movement speed: 100 units/s
- Jump velocity: -300 units/s

## Code Patterns

- Godot's scene-based architecture with node hierarchy
- Exported node references using `@export`
- Physics processing in `_physics_process(delta)`
- Animation state management based on character state
- Movement uses `move_and_slide()` for automatic collision handling