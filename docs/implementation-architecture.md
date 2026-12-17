# Prototype implementation architecture

This page describes the implementation in the prototype directory and distinguishes it from systems that are only planned.

## Runtime responsibilities

| Component | Responsibility | State |
|---|---|---|
| main.gd / GameRoot | Boot orchestration, spawn player/guard, connect signals, checkpoint recovery, prototype HUD and one objective | Implemented; still owns several orchestration responsibilities |
| world_builder.gd / WorldBuilder | Build test environment, ground, trees, torii, obstacles, ambient environment and sun | Implemented |
| player_controller.gd / PlayerController | CharacterBody3D motion, camera yaw/pitch, jump, stealth speed, dodge, attack cooldown, damage/death/respawn | Implemented |
| guard_ai.gd / GuardAI | Patrol, investigate last known location, chase, return home, FOV, raycast LOS and wind-up attack | Implemented as simple prototype AI; no nav mesh |
| touch_controls.gd / TouchControls | Virtual joystick, camera drag, action buttons, responsive sizing, safe-area margins and focus-loss cleanup | Implemented in source; not manually device-verified |
| touch_overlay.gd | Draw virtual joystick background and thumb | Implemented |
| content_catalog.gd / ContentCatalog | Load and parse JSON dictionaries; check required keys | Implemented |
| smoke_test.gd | Parse runtime scripts and verify deterministic gameplay paths | Implemented and run in GitHub Actions |
| SaveManager | Versioned local persistence, atomic writes, migration and recovery | Not implemented |
| MissionManager | Reusable mission/objective state and rewards | Not implemented; one shrine objective is handled by GameRoot |
| SettingsManager | Persist camera, audio, graphics, UI and accessibility options | Not implemented |
| AudioManager | Audio buses and event-driven SFX/music | Not implemented |

The prototype has no network layer. Movement, guard logic, shrine objective and local runtime state run in one scene.

## Guard state machine

PATROL → CHASE when the player is visible inside the guard's configured FOV and raycast line-of-sight.

CHASE → INVESTIGATE when line-of-sight is lost. The guard moves toward the last known player position.

INVESTIGATE → CHASE if the player is reacquired; otherwise it transitions to RETURN_TO_PATROL when the timer expires or the last-known location is reached.

RETURN_TO_PATROL → PATROL when the guard reaches its saved home position.

The guard currently steers directly toward targets. It does not route around arbitrary obstacles. Add NavigationAgent3D only after a representative obstacle layout exists.

## Combat flow

1. Player requests an attack.
2. PlayerController rejects the request when dead or on cooldown.
3. GameRoot checks target range and facing.
4. GuardAI receives a hit and loses one health point.
5. GuardAI starts a wind-up before attacking the player.
6. Player dodge/death/respawn protection is checked when damage is resolved.

This is not an animation-driven weapon hitbox system. Before adding combos, implement one readable light attack with attack phases, hitbox/hurtbox separation, recovery, hit reaction and regression tests.

## Data-driven content

The prototype consumes two JSON definitions:

- prototype/data/enemies/cedar_guard.json configures health, speeds, patrol distance, FOV, detection range, attack radius, wind-up, cooldown and investigation time.
- prototype/data/missions/cedar_shrine_clue.json configures title, world position, interaction radius, checkpoint offset and completion message.

Example item and dialogue data are stored separately and are not yet consumed by runtime systems. Validate content changes with:

    python scripts/validate_content_data.py

Keep content IDs stable after they are referenced by a save file. Increment schema_version when a data format changes incompatibly. Add migration rules before shipping persistent player progress.

## Save-data contract to implement next

The first save schema should contain schema version, player checkpoint, objective completion ID, basic progression IDs and user settings. Keep it local. Write to a temporary file, parse/validate the new data, then replace the active file while retaining one previous valid backup. Handle missing, corrupt and unknown-version files as recoverable states. Never store secrets or payment credentials.

## Test boundaries

GitHub Actions verifies script parsing, project import, selected gameplay state paths, JSON content, resource paths and local Markdown links. It does not simulate a player using a touchscreen, prove the camera feels correct, or measure Android FPS, thermal load or battery drain. See the project status ledger and the prototype audit.
