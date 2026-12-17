# Cedar Valley — Godot Starter Prototype

This is a small, original, primitive-mesh proof-of-fit sample for the Mobile Game Dev Blueprint. It is not a finished open-world game and there is no Android APK in the repository.

## Engine baseline

- Godot 4.8 stable (standard build; no .NET required).
- Mobile renderer.
- GDScript only; no add-ons or paid plugins.
- Landscape 1280 × 720 design viewport; responsive touch-control sizing.

Godot 4.8 was listed as stable in the official archive on 17 December 2026. Check the official archive before upgrading: https://godotengine.org/download/archive/

## Open the project

1. Download the standard Godot 4.8 editor from https://godotengine.org/download/windows/.
2. Extract the ZIP; Godot is self-contained.
3. Open this prototype folder in the Project Manager.
4. Press Run.

The scene uses built-in meshes and materials and local JSON content. It has no imported art, plugins, paid tools or external runtime dependencies.

## Controls

### Desktop
- WASD / arrow keys: move.
- Right-click and drag: capture mouse and rotate camera.
- Escape: release the mouse.
- J or left mouse button: request a light attack; guard must be close and in front.
- E: interact with the glowing shrine clue.
- C: toggle stealth (slower movement and reduced guard detection range).
- Shift: dodge (short cooldown; temporary dodge invulnerability).
- Space: jump.

### Touchscreen
- Left side: drag the virtual joystick to move.
- Right side: drag to rotate the camera, outside the action-button area.
- On-screen buttons: Sneak, Interact, Dodge, Jump and Attack.
- Button size and position scale with viewport dimensions; fullscreen safe-area margins are applied where the display server reports them.

## Implemented in source

- Procedural Cedar Valley clearing, ground collision, tree-trunk collision and torii collision.
- Third-person CharacterBody3D movement, jump, camera yaw and single-source camera pitch.
- Keyboard/mouse and responsive two-zone touchscreen controls.
- Player attack cooldown, health, dead state/input lock, respawn and brief post-respawn immunity.
- Out-of-bounds recovery to the latest runtime checkpoint.
- Guard patrol, investigate, chase and return-to-home states.
- Guard vision cone, stealth-adjusted detection radius and raycast line-of-sight.
- Guard attack wind-up, facing check and cooldown.
- Shrine clue interaction that updates the runtime checkpoint.
- Runtime JSON configuration for the guard and shrine mission.
- Headless smoke test for script parsing, data loading, selected gameplay states, checkpoint recovery, guard return and raycast obstruction.

## Content data

- data/enemies/cedar_guard.json is consumed by GuardAI.
- data/missions/cedar_shrine_clue.json is consumed by the main scene controller.
- data/items/recovery_charm.example.json and data/dialogue/shrine_keeper.example.json are examples only. There is no inventory or dialogue runtime.

Validate the JSON examples from the repository root:

    python scripts/validate_content_data.py

## Automated validation

From this folder, using the standard Godot 4.8 executable:

    godot --headless --editor --path . --quit
    godot --headless --path . --script res://tests/smoke_test.gd

The GitHub Actions workflow checks the official Godot download checksum, imports the project, parses the scripts and runs the headless smoke test.

## Known limitations

- This is a prototype slice, not an open world or production combat system.
- Direct guard steering is used; there is no NavigationAgent3D or navigation mesh.
- Player attacks use range/facing checks and a cooldown. No sword animation, weapon hitbox, attack recovery animation or enemy hit reaction exists yet.
- No save/load, settings, inventory, general mission framework, optional secret, audio bus, music, animation rig or accessibility audit exists yet.
- Touch input has not been manually tested across aspect ratios, notches, tablets or multi-touch devices.
- No Android export preset, APK/AAB, phone installation or real-device performance benchmark is included.
- Headless tests verify parsing and selected logic paths; they do not prove visual quality, input feel, sustained FPS, battery or thermal performance.

See the [project status ledger](../docs/project-status.md) and [detailed prototype audit](../docs/prototype-audit-2026-12-17.md).
