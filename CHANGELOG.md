# Changelog

## [Unreleased]
- Updated the game roadmap for a five-female-character open-world direction, shared wardrobe compatibility, production garment pipeline, high-quality hair / cloth / accessory physics, animation integration and staged Android validation.
- Added character roster / wardrobe specification and character physics requirements; explicitly marked these as design requirements, not implemented features.
- Fixed player death/input lock, out-of-bounds checkpoint recovery, camera pitch ownership, guard return-to-home, guard vision raycasts, and environment collision.
- Improved responsive touch controls, safe-area margins, touch sensitivity, and focus-loss input cleanup.
- Extracted world construction and added a JSON content catalog for guard and shrine mission tuning.
- Added content JSON validation, broader headless regression checks, and official Godot binary SHA-512 verification in CI.
- Added an implementation architecture guide, prototype audit record, performance budget, asset workflow, regional compliance worksheet, and filled examples.
- Keep Android export and real-device validation marked as not run until a physical device test is completed.

## [0.2.0] — Godot starter prototype
- Added a Godot 4.8 starter project with a primitive Cedar Valley test environment.
- Added third-person movement, camera controls, touchscreen input controls, basic guard AI, a short-range three-hit guard encounter, player health, dodge, stealth, respawn, and a shrine interaction.
- Added a headless smoke test for script parsing, scene setup, input actions, player damage/respawn, shrine objective interaction, and guard defeat; added a Godot GitHub Actions workflow.
- Clarified prototype limitations and the need for real Android-device validation.

## [0.1.0] — Documentation baseline
- Added nine editable planning documents derived from the SAMURAI: FIVE REALMS source pack.
- Added reusable project, AI-task, feature-specification, asset-license, bug-report, changelog, decision-log, and work-session templates.
- Added public contribution, security, conduct, licensing, citation, and maintainer guidance.
- Added a dependency-free Markdown link and heading-anchor checker.
- No playable build or tested Android release is included in v0.1.0.
