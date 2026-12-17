# Cedar Valley — Godot Starter Prototype

This is a small, original, primitive-mesh proof-of-fit sample for the Mobile Game Dev Blueprint. It is not a finished open-world game.

## Engine baseline

- Godot **4.8 stable** (standard build; no .NET required).
- Mobile renderer.
- GDScript only; no add-ons or paid plugins.
- Landscape 1280 × 720 viewport target; scalable UI.

Godot 4.8 was the stable release listed by the official Godot download archive on 17 December 2026. Re-check the official archive before upgrading: https://godotengine.org/download/archive/

## Open the project

1. Download the standard Godot 4.8 editor from https://godotengine.org/download/windows/.
2. Extract the ZIP; Godot is self-contained.
3. Open this `prototype` folder in the Project Manager.
4. Run the project (F6/F5 or the Play button).

The prototype uses built-in meshes and materials only. It has no imported assets, plugins, or external dependencies.

## Controls

### Desktop

- WASD / arrow keys: move.
- Right-click and drag: capture mouse and rotate the camera.
- Escape: release the mouse.
- J or left mouse button: attack (guard must be within range and in front).
- E: interact with the glowing shrine clue.
- C: toggle stealth (slower movement and reduced guard detection range).
- Shift: dodge (short cooldown; avoids a guard strike while the dodge window is active).
- Space: jump.

### Touchscreen

- Left side: drag the virtual joystick to move.
- Right side: drag to rotate the camera, away from the action buttons.
- On-screen buttons: Sneak, Interact, Dodge, Jump, Attack.

## What is implemented

- A small Cedar Valley-inspired test clearing built from primitive meshes.
- Third-person CharacterBody3D movement, jump, and follow camera.
- Keyboard/mouse input and a two-zone touchscreen control layer.
- One simple enemy patrol/detection/chase state with a close-range attack.
- Basic three-hit guard encounter, player health, dodge window, and automatic respawn.
- Simple stealth toggle that slows the player and reduces the guard detection radius.
- A shrine-clue interaction objective and HUD feedback.
- A headless smoke test for gameplay-script parsing, scene/player/guard/objective initialization, input actions, damage/respawn, objective interaction, and the three-hit encounter.

## Known limitations

- This is a prototype slice, not an open world or a production combat system.
- No navigation mesh/pathfinding, save system, settings menu, audio, animation rig, inventory, quest framework, or accessibility audit is included yet.
- The touchscreen layout needs testing across real phone aspect ratios and touch devices.
- No Android export or device performance benchmark is included in the repository yet.
- The test checks scene setup and basic logic paths; it does not prove visual quality, input feel, thermal performance, or sustained FPS.

## Headless validation

From this folder, with the standard Godot 4.8 executable available:

```bash
godot --headless --editor --path . --quit
godot --headless --path . --script res://tests/smoke_test.gd
```

The repository's GitHub Actions workflow runs these checks on pushes and pull requests.
