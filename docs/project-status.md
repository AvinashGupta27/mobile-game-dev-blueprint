# Project status

**Status: documentation baseline — not a playable game.**

## Present
- Project charter and scope baseline.
- Game design and five-realm roadmap.
- Provisional Godot 4.x Mobile renderer / GDScript architecture.
- Local-first system boundaries and save-data principles.
- AI-assisted change-control workflow.
- Hardware safety, tool selection, asset licensing, monetization, security, privacy, and QA plans.
- Maintainer and contributor guidance.

## Not present or not validated
- No Godot project or playable scene.
- No Android APK or tested export.
- No implemented character controller, combat, enemy AI, missions, or save system.
- No measured FPS, memory, thermal, battery, or crash-rate results on a target phone.
- No backend, multiplayer, account, ad, analytics, or purchase integration.
- No rights-cleared production game-asset pack.

## Current decisions
| Decision | Status |
|---|---|
| Android-first | Planning baseline |
| Offline-first single-player | Planning baseline |
| Godot 4.x Mobile renderer | Provisional; requires proof-of-fit |
| GDScript | Provisional |
| Cedar Valley vertical slice | Planning baseline |
| Five realms | Long-term direction, not MVP scope |
| Multiplayer | Explicitly excluded from MVP |

## Next evidence required
1. Create a minimal Godot project and commit a clean baseline.
2. Build one static 3D test scene with a placeholder player and camera.
3. Export to Android and run on at least one real phone.
4. Record reproducible performance, stability, and thermal observations.
5. Decide whether the engine and scope remain viable.

Do not convert a planning target into a performance claim without test evidence.
