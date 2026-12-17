# v0.2.0 — Godot starter prototype

**Release type:** starter prototype and CI baseline; not an Android game release.

## Included

- A Godot 4.8 stable project under `prototype/`.
- A procedural Cedar Valley-inspired clearing built from built-in meshes and materials.
- Third-person movement, camera, mouse control, keyboard input, a virtual joystick, touch camera drag, and on-screen buttons.
- One simple guard patrol / detection / chase behaviour.
- A short-range three-hit guard encounter, player health, dodge window, stealth toggle, and respawn.
- A stealth toggle that reduces movement speed and guard detection range.
- A shrine-clue interaction objective and HUD feedback.
- A headless smoke test that verifies gameplay-script parsing, scene/player/guard/objective initialization, input actions, player damage/respawn, shrine interaction, and a three-hit guard encounter.
- GitHub Actions workflows for documentation validation and Godot headless import / smoke testing.

## Not included

- Android APK / AAB, real-device performance or thermal measurements.
- Full animation, navigation mesh, save/load, inventory, quest framework, audio, accessibility audit, or production combat.
- Multiplayer, accounts, backend, ads, analytics, or billing.

## Verification

The GitHub Actions Godot workflow imports the project in headless mode and runs `prototype/tests/smoke_test.gd`. This checks gameplay-script parsing, scene initialization, and selected gameplay logic paths; it does not certify real-device input, FPS, battery, temperature, or gameplay quality.

## Next milestone

Open the project in Godot 4.8 on the maintainer's development laptop, export to an Android phone, and publish measured test evidence before calling the slice mobile-ready.
