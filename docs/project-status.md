# Project status and validation ledger

**Baseline date:** 16 December 2026 (source document set)  
**Repository edition:** 0.2.0 documentation + starter prototype, assembled 17 December 2026  
**Status:** documentation plus a small Godot proof-of-fit scaffold; Android device validation remains pending

## Confirmed from the source pack

- The concept is an Android-first, third-person, single-player samurai action-adventure.
- The intended core loop combines exploration, stealth, melee combat, environmental clues, and optional discoveries.
- The first region is Cedar Valley; the source pack estimates an initial block-out around 200 m × 200 m, subject to performance and layout testing.
- The starter prototype is pinned to Godot 4.8 stable, Mobile renderer, and GDScript. This validates project import and scene construction in CI, not Android device performance.
- The MVP excludes real-time multiplayer, shared-world simulation, cloud services, ads, purchases, and always-online play.
- The roadmap requires a proof-of-fit scene, a real Android device test, backups, and acceptance gates before expansion.

## Not yet demonstrated

| Claim or feature | Evidence status | Required proof before claiming it works |
|---|---|---|
| Godot project import / gameplay-script parsing / scene initialization | CI checks added for Godot 4.8 | Keep the GitHub Actions import and smoke test passing; then open in the desktop editor |
| Android export | Not run | Export, install, and launch on a real Android phone |
| Third-person controls | Implemented in prototype source; not manually validated on hardware | Test movement, camera, touchscreen input, and screen ratios on actual devices |
| Enemy patrol / detection | Implemented as a simple prototype state behaviour; CI validates script parsing and scene setup, not moment-to-moment behaviour | Test detection, patrol transitions, and chase behaviour during actual play |
| Combat / stealth | Basic guard encounter, player health, dodge, stealth toggle, and respawn implemented in source; no animation system | Manually test timing, hit feedback, stealth readability, and recovery |
| Save / load | Design only | Restart, force-close, old-schema, low-storage and corruption tests |
| 30 FPS mobile baseline | Initial hypothesis | Sustained representative gameplay profiling on a named device, with test conditions |
| 60 FPS on high-tier devices | Optional hypothesis | Sustained thermal and frame-pacing tests across target devices |
| 100,000 concurrent players | Not a project capability claim | Backend architecture, measured request profiles, cost model, load and recovery tests; current MVP has no shared-world server simulation |
| Security / anti-tamper | Design guidance only | Threat model, implementation review, and tested server-side validation for any future online entitlements |

## Important interpretation rules

- The 200 m × 200 m region size is a block-out estimate, not an engine or performance guarantee.
- The Android 30 FPS target and optional 60 FPS tier are hypotheses, not benchmark results.
- The five-realm concept is a long-term creative direction, not a launch commitment.
- The revenue arithmetic and proposed INR price bands in the monetization document are illustrations / hypotheses, not forecasts or validated market research.
- Any store fees, engine eligibility thresholds, free cloud quotas, SDK versions, and ad policies must be checked again at the time of use.
- No document in this repository proves that the laptop can run the finished game safely. The hardware policy is conservative project guidance, not a manufacturer guarantee.

## Personal-data sanitization

The public Markdown edition intentionally generalizes or removes exact laptop model identifiers, CPU/GPU model identifiers, partition capacities, and personal storage paths present in the working pack. Use your own local values privately when following the policy.

## Source lineage

This edition is derived from the supplied documentation archive: nine editable DOCX planning documents, nine individual PDFs, one 22-page combined handbook, official-reference notes, and reusable templates. The repository keeps the nine planning documents as Markdown for discoverability and editing; duplicate DOCX/PDF copies are not included in this public edition.

## Prototype implementation status

| Feature | Status | Evidence / limitation |
|---|---|---|
| Primitive Cedar Valley scene | Implemented in source | Procedural built-in meshes; no imported environment assets |
| Third-person player movement | Implemented in source | Keyboard and virtual joystick code; needs hands-on input tuning |
| Stealth / dodge | Implemented in source | Slower stealth movement and reduced guard detection range; timed dodge window |
| Camera control | Implemented in source | Right mouse drag and right-side touch drag |
| Guard patrol / detection / chase | Implemented in source | One simple CharacterBody3D state behaviour; no NavigationAgent |
| Short-range guard combat / player health | Implemented in source | Three-hit guard, player health, dodge window, and respawn; no animation system |
| Shrine clue objective | Implemented in source | Proximity interaction with HUD feedback |
| Headless scene smoke test | Added | CI checks gameplay-script parsing, scene/player/guard/objective initialization, input actions, damage/respawn, shrine interaction, and guard defeat |
| Android export / device performance | Not verified | Must be tested on a physical Android phone |
| Save / load, inventory, quests, settings, audio | Not implemented | Later milestones |

The CI smoke test is not a substitute for real-device acceptance testing.
