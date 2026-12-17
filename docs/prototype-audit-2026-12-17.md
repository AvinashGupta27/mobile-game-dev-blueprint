# Godot starter prototype audit — 17 December 2026

## Scope

This is a source-level review of the Godot starter prototype. It separates defects from features that have not yet been built. The audit did not run the editor interactively, export an APK, or test a physical Android device. GitHub Actions provides headless import and logic checks, not a substitute for those tests.

## Fixes applied

| Finding | Resolution | Automated evidence | Still needs manual validation |
|---|---|---|---|
| Player can fall beyond the ground | Added out-of-bounds detection and recovery to the latest checkpoint. Shrine completion updates the checkpoint. | Smoke test moves the player beyond the boundary and verifies recovery to the saved checkpoint. | Walk off all four edges, jump outside bounds, and inspect the respawn feel in editor / phone. |
| Death does not disable player | Added a dead state. Dead physics clears velocity and returns before movement/input handling. Further damage, attacks and interactions are rejected. | Smoke test applies lethal damage, checks dead state, velocity reset, and rejected actions. | Check death presentation, repeated deaths, and timing in interactive play. |
| Guard patrol return ignores Z | Added PATROL, INVESTIGATE, CHASE and RETURN_TO_PATROL states. Return steering uses the full home position including Z. | Smoke test displaces the guard in X and Z and checks return velocity toward the original Z coordinate. | Test movement around obstacles; there is no navigation mesh/pathfinding yet. |
| Camera pitch applied twice | Removed the child Camera3D pitch. CameraPivot is the single pitch source. | Smoke test checks Camera3D local X rotation is zero and CameraPivot owns the initial pitch. | Inspect orientation and pitch limits using mouse and touch. |
| Trees and torii were visual only | Added StaticBody3D and CollisionShape3D to tree trunks and torii pieces. | Smoke test checks obstacle nodes exist; ray test confirms an inserted obstacle blocks sight. | Manually check player/guard collision, the torii opening and tight spaces. |
| Guard sees through obstacles | Added configurable FOV, stealth-reduced range, raycast LOS, last-known-position investigation, attack wind-up, facing check and cooldown. | Smoke test checks clear LOS and blocked LOS. | Test FOV edges, occlusion, telegraph timing and full gameplay. |
| Player attack is button-to-damage | Added player attack cooldown and guard attack wind-up/cooldown/facing checks. | Smoke test rejects an immediate repeated player attack request and keeps the guard defeat path covered. | Damage still resolves through a direct range/facing check. No sword animation, weapon hitbox, recovery animation or enemy hit reaction yet. |
| Touch layout uses fixed offsets | Buttons now size/position from viewport dimensions, with fullscreen safe-area margins, button scaling, separate touch sensitivity, responsive joystick radius and focus-loss cleanup. | Godot imports and parses the scripts. | CI does not simulate touch. Test notches, tablets, aspect ratios, UI scaling, interrupted gestures and reachability on devices. |
| Main script has too many responsibilities | Extracted environment construction into WorldBuilder. Added ContentCatalog and JSON-driven guard/mission tuning. | Headless smoke test parses these scripts and verifies runtime data is loaded/applied. | Main still owns spawning, HUD, interaction and respawn. Further separation into mission/UI/save systems remains future work. |

## Data-driven content added

The prototype now reads:
- prototype/data/enemies/cedar_guard.json — guard tuning.
- prototype/data/missions/cedar_shrine_clue.json — shrine position, interaction radius, checkpoint offset and completion message.

The item and dialogue JSON files are examples only; inventory and dialogue runtime systems do not exist yet. Python CI validates all four data examples. Godot smoke tests verify the runtime-loaded guard and mission configuration.

## Remaining gaps

| Area | Current truth | Next implementation / evidence |
|---|---|---|
| Local save/load | Not implemented | Versioned schema, atomic writes, previous-save backup, migration/corruption tests. |
| Settings | Not implemented | Camera, audio, graphics, UI scale, language, vibration and input options. |
| Mission system | One data-driven shrine objective | Reusable objectives, prerequisites, completion/reward rules and persistence. |
| Secret discovery | Not implemented | One hidden route and optional reward. |
| Navigation | Direct steering only | NavigationAgent3D after a real obstacle layout exists. |
| Animation | No character rigs/state machines | Idle, walk, attack, dodge, hit and death animation set. |
| Production combat | Simple range/facing checks and attack timers | Weapon hitbox, hurtbox, attack phases, recovery and hit reactions. |
| Sound | No audio event system | Audio buses, volume settings, footsteps, ambience and combat cues. |
| Performance | No Android measurements | Named-device frame pacing, memory, thermal, battery and crash report. |
| Android build | No APK/AAB | Configure export templates/SDK, build a debug artifact, install on a phone. |
| Global compliance | Checklist only | Market-by-market store/legal review when data, ads, accounts or billing are introduced. |

## Verification boundary

A passing GitHub Actions run demonstrates the exact headless checks in the workflow. It does not demonstrate a playable Android build or touchscreen quality.

## Recommended order

1. Open and play the fixed prototype in the desktop Godot 4.8 editor.
2. Add local save/load and settings.
3. Build one complete short mission plus one optional secret.
4. Add basic character animation and sound events.
5. Export a debug APK and test on at least two Android devices.
6. Record actual performance before revising provisional budgets.
7. Keep ads, billing, analytics, accounts and online systems deferred until the core single-player slice is stable.
