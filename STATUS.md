# Repository status

**Current baseline: documentation plus Godot starter prototype.**

The repository contains nine editable SAMURAI planning documents, reusable templates, maintainer policies, a Godot 4.8 starter prototype, data-driven guard/mission examples and CI workflows.

## Latest source-level fixes

- Player death now locks movement and gameplay input; respawn restores health and grants brief invulnerability.
- Out-of-bounds player recovery returns to the latest runtime checkpoint.
- Guard AI has patrol, investigate, chase and return-to-home states, plus FOV and raycast line-of-sight.
- Camera pitch has one source of truth.
- Trees and torii structures have collision.
- Touch-control sizing is viewport-responsive and includes fullscreen safe-area margins and focus-loss input cleanup.
- World construction is extracted to WorldBuilder; guard and shrine tuning are loaded from JSON through ContentCatalog.
- CI checks content JSON, project resources, Godot import, script parsing and selected gameplay logic paths.

## Not complete / not verified

- No Android APK or AAB has been exported.
- No physical Android device has been used for input, frame-rate, memory, battery, thermal or crash testing.
- No local save/load, settings menu, inventory, general mission framework, optional secret, animation rig, audio event system or navigation mesh/pathfinding.
- Player attacks still use simple range/facing checks and cooldown; there is no weapon hitbox or animation-driven combat.
- No backend, multiplayer, accounts, ads, analytics or billing integration.
- No production game assets or store release.

Use docs/project-status.md as the single feature-status source of truth and docs/prototype-audit-2026-12-17.md for the remediation details.
