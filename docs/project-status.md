# Project status — single source of truth

**Last updated:** 17 December 2026  
**Current repository baseline:** documentation + Godot 4.8 starter prototype  
**Android package:** **No APK or AAB has been built or published.**

Use this table as the authoritative status source. Other documents should link here instead of maintaining separate completion claims.

## Feature status matrix

| Feature / system | Planned | Implemented in source | Automated CI coverage | Desktop interactive | Android device verified |
|---|---|---|---|---|---|
| Third-person movement | Yes | Yes | Script parse only; no simulated movement test | Not run | No |
| Camera yaw and pitch | Yes | Yes | Single-source pitch ownership checked | Not run | No |
| Keyboard input map | Yes | Yes | Required actions checked | Not run | No |
| Touch joystick, camera and buttons | Yes | Yes | Script parse only; no touch simulation | Not run | No |
| Responsive touch sizing / safe-area margins | Yes | Yes | Script parse only | Not run | No |
| Player health / death input lock | Yes | Yes | Death, velocity reset, action rejection checked | Not run | No |
| Dodge / temporary invulnerability | Yes | Yes | Respawn immunity checked; dodge timing not simulated | Not run | No |
| Player attack cooldown | Yes | Yes | Immediate repeated request rejected | Not run | No |
| Guard patrol / investigate / chase / return | Yes | Yes | Return vector checked; full state transitions not simulated over time | Not run | No |
| Guard FOV / raycast line-of-sight | Yes | Yes | Clear and blocked ray paths checked | Not run | No |
| Guard attack wind-up / facing / cooldown | Yes | Basic implementation | Script parse only; attack timing not simulated | Not run | No |
| Tree trunk / torii collision shapes | Yes | Yes | Obstacle presence checked; ray occlusion tested | Not run | No |
| Physical player collision with environment | Yes | Collision shapes are present | Not yet tested as moving-body collision | Not run | No |
| Out-of-bounds player recovery | Yes | Yes | Player returns to latest runtime checkpoint | Not run | No |
| Shrine objective / checkpoint update | Yes | One data-driven objective | JSON load, objective completion and checkpoint update checked | Not run | No |
| Guard / mission configuration | Yes | JSON loaded at runtime | Python schema check + Godot load/config checks | Not run | No |
| Item definition | Future | Example JSON only | Schema/required fields checked | N/A | No |
| Dialogue definition | Future | Example JSON only | Schema/required fields checked | N/A | No |
| Local save / load / migration | Yes | No | No | Not run | No |
| Settings / accessibility menu | Yes | No | No | Not run | No |
| General mission framework | Yes | No; one objective only | No | Not run | No |
| Optional secret / reward | Yes | No | No | Not run | No |
| Animation system | Yes | No | No | Not run | No |
| Audio bus / event system | Yes | No | No | Not run | No |
| Navigation mesh / pathfinding | Future | No; guard steers directly | No | Not run | No |
| Android export / APK / AAB | Yes | No export preset or build artifact | No | Not run | No |
| FPS / memory / battery / thermal | Yes | No measurements | No | Not run | No |
| Multiplayer / backend / accounts | Not in MVP | No | No | N/A | No |
| Ads / billing / analytics | Deferred | No | No | N/A | No |

| Five female character roster | Yes | No; planning/specification only | No | Not run | No |
| Distinct character face/body/hair identities | Yes | No production character assets | No | Not run | No |
| Shared universal wardrobe | Yes | No; requirements documented | No | Not run | No |
| Outfit compatibility across five characters | Yes; 5 × 19 initial reference pairings | No | No | Not run | No |
| Production character meshes / facial rigs | Yes | No | No | Not run | No |
| Production outfit meshes / materials | Yes | No; references only | No | Not run | No |
| Hair secondary-motion simulation | Yes | No | No | Not run | No |
| Cloth / garment simulation | Yes | No | No | Not run | No |
| Jewellery / rigid accessory dynamics | Yes | No | No | Not run | No |
| Wind coupling for hair / cloth / foliage | Yes | No | No | Not run | No |
| Per-character wardrobe persistence | Yes | No | No | Not run | No |

## What CI currently proves

The GitHub Actions workflows validate:

- Local Markdown file links and GitHub heading anchors.
- Literal Godot `res://` resource references found in scripts, scenes and project settings.
- JSON structure and selected required fields for guard, shrine mission, item example and dialogue example.
- Godot 4.8 headless project import.
- Parsing / instantiability of gameplay scripts.
- Selected deterministic logic paths: attack cooldown, death/input lock, respawn protection, shrine checkpoint, out-of-bounds recovery, guard return vector, raycast line-of-sight with/without an obstacle, and the three-hit guard defeat path.
- SHA-512 verification of the downloaded Godot release archive against the official release checksum file.

These are automated source/project checks. They do **not** simulate interactive movement, touchscreen gestures, visual quality, animation, physical collision feel, sustained FPS, memory usage, battery drain, temperature, or an Android export.

## What is deliberately not claimed

- There is no Android APK/AAB in this repository.
- No physical Android phone has been used for input, compatibility, performance, thermal or battery testing.
- No finished open world, save/load, settings, inventory, general quest system, navigation mesh, animation, audio, ads, backend, billing, accounts or multiplayer exists.
- Godot Mobile renderer is a pinned starter choice, not a guarantee that the finished game will run on any particular device.
- Numeric performance values in the performance budget are hypotheses until measured under a repeatable test procedure.
- The audit is a source-level review; it is not an independent product certification.

## Immediate next milestones

1. Open and play the repaired prototype in the Godot 4.8 desktop editor; keep it as the current proof-of-fit baseline.
2. Approve five distinct character identity sheets and a shared skeleton / body-proportion strategy.
3. Build one character + one reference outfit as a production pipeline test; validate rigging, fabric materials, hair and motion before scaling to the other four.
4. Implement the universal wardrobe data model and test all outfit/character fit combinations.
5. Prototype hair, cloth, accessory and wind simulation with mobile quality tiers; measure before setting budgets.
6. Implement versioned local save/load, wardrobe persistence, settings, a reusable mission framework and an optional secret.
7. Prepare Android export only after desktop behaviour is reviewed; build a debug APK and test on at least two physical Android devices.
8. Record reproducible frame-pacing, memory, battery and thermal reports before publishing mobile performance claims.

See [the detailed prototype audit](prototype-audit-2026-12-17.md), [implementation architecture](implementation-architecture.md), [maintainer roadmap](maintainer-roadmap.md), [character / wardrobe specification](../examples/samurai-five-realms/09-character-roster-and-wardrobe.md), and [physics requirements](character-physics-and-clothing.md).
