# SAMURAI: FIVE REALMS — Project Blueprint

**Document baseline:** Version 1.0 · 16 December 2026  
**Status:** Planning only. No engine project, SDK, paid service, playable build, or device-performance validation is included.

This guide consolidates the nine source planning documents into a readable repository reference. The original plan is a proposed mobile-first, offline-first single-player game—not an implemented product. Engine choices, budgets, platform compatibility, and performance targets must be rechecked before implementation.

## 1. Project charter

### Product decision

Build a third-person fantasy samurai adventure for Android first. The experience combines open-region exploration, stealth, and melee combat. The commercial model is free-to-play with optional rewarded advertising and cosmetic or expansion purchases, introduced only after the core game is stable.

The five-realm concept is a long-term vision. The first release should be a compact, polished vertical slice.

**Guiding principle:** build a small region that is genuinely enjoyable before expanding the map. Preserve source code, protect development hardware, and prove performance on real phones.

### Confirmed constraints

| Area | Planning baseline |
|---|---|
| Platform | Android first; iOS only after Android is stable and a supported Mac/iOS build path exists. |
| Genre | Third-person 3D action-adventure with exploration, stealth, and melee combat. |
| World | Japan-inspired starting region, with forests, deserts, snow realms, and islands considered for later expansions. |
| Connectivity | Offline-first single-player; online only for optional services that genuinely need it. |
| Team and budget | Solo-led, AI-assisted, near-zero cash budget. No hardware upgrade assumed. |
| Multiplayer | No shared-world or real-time multiplayer simulation in the MVP. Players do not meet in the world. |

### First success definition

The first proof should demonstrate that a small region loads reliably; the character can move, rotate the camera, interact, and complete one objective; one enemy can patrol, detect, and enter combat; the scene can export to Android and run on a real phone; and the project can be restored from Git plus a separate backup.

No ads, purchases, analytics SDK, backend, or always-online requirement belongs in the first prototype.

### Non-goals and claims not made

The planning baseline does not promise five huge worlds, photorealistic AAA graphics, 100,000 concurrent online players, perfect anti-reverse-engineering, guaranteed free cloud GPU compute, or compatibility with every device. These claims require independent implementation and verification.

## 2. Game design

### Player promise

A lone wandering samurai explores a mythic archipelago. Players are rewarded for curiosity: noticing environmental clues, finding hidden paths, helping strangers, uncovering stories, and choosing when to fight, sneak, evade, or explore.

### Core gameplay loop

1. Enter a region and observe landmarks, weather, sounds, tracks, or unusual activity.
2. Choose a destination, follow a rumour, or investigate an environmental clue.
3. Approach an encounter by negotiating, sneaking, distracting, evading, or fighting.
4. Complete the objective and optionally discover a secret or recover a story fragment.
5. Earn progression rewards that are available through normal play.
6. Return to free exploration without being forced immediately into another mission.

### First region: Cedar Valley

The proposed block-out is roughly 200 m × 200 m of traversable space, adjusted to actual editor and phone performance. This is a prototype scale, not a final world-size target.

| Landmark | Gameplay purpose |
|---|---|
| Forest path | Teach movement, camera control, and navigation. |
| Small shrine | Introduce a quiet discovery or lore interaction. |
| Abandoned camp | Teach stealth, enemy awareness, and optional combat. |
| River crossing | Create a vista and a navigation choice. |
| Hidden entrance | Reward observation with one optional secret. |
| Lookout ridge | Reveal the region’s geography and guide the player visually. |

### Long-term realm identities

| Realm | Visual identity | Gameplay identity | Status |
|---|---|---|---|
| Japan / Cedar Valley | Misty cedar forest, shrines, villages, cliffs | Stealth routes, folklore clues, sword encounters | MVP region |
| Wild Forest | Dense canopy, wetlands, ancient trees | Tracking, wildlife avoidance, hidden paths | Future |
| Desert Empire | Wind-carved rock, ruins, heat haze | Water routes, buried ruins, visibility challenges | Future |
| Snow Kingdom | Snowfields, frozen passes, pine forests | Optional cold exposure and tracking in snow | Future |
| Island Chain | Coasts, reefs, cliffs, jungle interiors | Boats, storms, coastal mysteries | Future |

### Mobile controls

- Movement: left virtual stick; walk/run with pressure or sprint toggle.
- Camera: right-side drag with sensitivity and inversion settings.
- Combat: contextual light attack; add heavy attacks or combos only after the baseline feels reliable.
- Defence: dodge and block; parry only after core combat works.
- Stealth: one simple crouch/concealment interaction in the MVP.
- Interaction: one context button for doors, clues, items, and conversations.
- Accessibility: adjustable sensitivity, UI scale, subtitles, vibration, and graphics presets.

### MVP boundaries

**Included:** one playable samurai, third-person camera, touch controls, one small region, one short mission, one optional secret, one enemy archetype with basic patrol/detection, simple sword attack/dodge/hit feedback, local save/settings, and Android test build.

**Deferred:** multiple playable characters, co-op, PvP, five complete worlds, seamless globe, vehicles/boats, advanced enemy factions, boss roster, deep crafting, complex combat trees, cloud save, accounts, guilds, live events, and iOS launch.

### Quality principles

Prioritize clarity before spectacle. Controls, enemy telegraphs, and objectives must be readable on a phone. Exploration should be rewarding without exposing every secret through map icons. Purchases must not sell combat power or lock essential story content. Do not copy protected characters, maps, music, animation, UI, or stories from other games; use references only to study broad design qualities.

## 3. Technical architecture

### Provisional technology choice

- Engine: Godot 4.x stable.
- Renderer: Mobile renderer.
- Primary scripting: GDScript.
- Initial target: Android.
- Simulation: local single-player.
- Backend: deferred until a real feature requires it.
- Versioning: Git plus a separate off-device backup.

Godot was selected provisionally for its MIT license and zero engine-royalty objective. Preserve required copyright and license notices, including third-party notices. This is not a claim that Godot can reproduce every feature of a proprietary engine.

A minimal proof-of-fit should precede any engine commitment. Do not install multiple engines and Android toolchains before the first benchmark.

### System layers

| Layer | Responsibilities | MVP approach |
|---|---|---|
| Presentation | HUD, menus, camera, settings | Local, touch-first UI |
| Gameplay | Movement, combat, stealth, interaction, AI | Simulated locally |
| World | Region scenes, landmarks, triggers | One compact scene initially |
| Content data | Items, missions, dialogue, tuning | Data-driven resources or versioned JSON |
| Persistence | Progress, settings, checkpoints | Validated local save |
| Online adapters | Auth, cloud save, purchases, rewarded ads | Interfaces planned; integrations deferred |
| Telemetry | Crash and performance metrics | Privacy-minimal; add only after policy review |

### Local-first rules

Movement, exploration, combat, stealth, missions, and story state should not require a network round-trip. Cloud saves, purchases, ads, and future events may use online services only when needed. Design account linking and save-conflict resolution before enabling cloud sync. Use platform billing and authoritative entitlement validation for purchases.

Because players do not meet one another, 100,000 simultaneous play sessions would not imply 100,000 server-side world simulations. Accounts, cloud saves, purchase state, analytics, and ad requests can still create backend load. Do not claim capacity without request-rate modelling, rate limits, caching, recovery testing, and load tests.

### Mobile performance strategy

- Bake lighting for static geometry; use few dynamic lights.
- Apply LOD, frustum/occlusion culling, object pooling, and instancing where supported.
- Limit transparent overdraw, large particle systems, shadow-casting lights, and post-processing.
- Compress textures and use appropriate texture sizes.
- Load region chunks deliberately; do not keep all realms resident.
- Use adaptive graphics tiers and begin with a 30 FPS baseline; target 60 FPS only on devices that sustain it.
- Profile the same representative scene on laptop and real phone.

These are design practices, not measured outcomes. Record actual frame pacing, memory, battery, thermal, and crash data on each test device.

### Save-data model

Include a schema version, settings, checkpoint, unlocked items, mission flags, and progression identifiers. Write atomically: write a temporary file, validate it, then replace the previous file. Retain a previous valid save until the new save is confirmed. Never store API secrets, payment credentials, or private signing keys in the game client.

## 4. Roadmap and AI-assisted workflow

### Milestone roadmap

| Phase | Deliverable | Exit gate |
|---|---|---|
| 0 — Protect and prepare | Backup plan, Git repo, docs, hardware baseline | A restore test succeeds; no unchecked installs |
| 1 — Engine proof-of-fit | Small Godot scene, placeholder player, camera, Android export | Editor stable; APK runs on a real phone |
| 2 — Core controller | Third-person movement, camera drag, touch UI, settings | Controls readable and responsive |
| 3 — Combat and stealth | One enemy, patrol/detection, attack, dodge, hit feedback | One encounter is playable and understandable |
| 4 — Cedar Valley slice | Compact environment, shrine, river, camp, hidden route | Player can explore, find a secret, finish one objective |
| 5 — Save and polish | Local save, UI, audio, performance tiers | Save survives restart; phone meets measured baseline |
| 6 — Closed test | Small invited cohort, crash reports, feedback | Critical issues fixed; first 10 minutes understood |
| 7 — Online commerce | Optional account/cloud sync/ads/purchases | Privacy and store-policy review; transactions tested |
| 8 — Expansion | New regions and content | Retention, device coverage, and budget justify expansion |

### First ten work sessions

1. Confirm the engine decision and read the current stable download and Android export guide.
2. Create local Git repository and an empty project; commit the baseline.
3. Build a small static test scene and record memory, temperature, and stability observations.
4. Add a third-person placeholder character and follow camera.
5. Add mobile movement and camera touch controls.
6. Export a test APK and install it on a real Android phone.
7. Add one basic enemy patrol and detection state.
8. Add one interaction or mission trigger and local save.
9. Profile the same scene on laptop and phone; reduce expensive features if needed.
10. Write a milestone review and decide whether to continue, simplify, or change the engine.

### AI task contract

Every AI coding request should specify:
- Goal and non-goals, including what must not change.
- Exact engine version, renderer, and target platform.
- Exact file paths to create or edit; avoid broad refactors.
- Essential dependencies and why each is needed.
- Expected editor, RAM, GPU, and disk impact plus a low-resource option.
- Run steps, expected behaviour, edge cases, and acceptance criteria.
- Git commit/branch and rollback steps before destructive changes.

### Change control

Work on one major feature at a time. Keep commits small and named. Never overwrite a known-good project without backup and Git commit. Do not bulk-delete, bulk-import, upgrade the engine, or update packages without review. After each feature, inspect the diff, run checks, update the changelog, and commit. Never fabricate successful test results; use actual logs and screenshots.

## 5. Hardware safety and storage

The original planning documents were built around constrained Windows laptop hardware. Public projects should adapt these policies to their own machine rather than treating any one computer's numbers as universal.

- Use the laptop on a hard, flat, ventilated surface; keep intake and exhaust vents unobstructed.
- Use a manufacturer-compatible charger.
- Do not overclock, undervolt, disable thermal protections, or force unsafe power settings for a game prototype.
- Use modest editor preview quality and a 30 FPS cap where practical.
- Avoid simultaneous heavy game-editor, 3D-rendering, and asset-conversion workloads.
- Do not run prolonged synthetic GPU burn-in tests; profile normal project workloads.
- Install tools and drivers only from official sources.
- Pause work if the system repeatedly freezes, shuts down, severely throttles, or reports overheating. Stop and seek qualified service for suspected electrical or battery faults.

Track free space separately for each volume. Establish a minimum free-space buffer before installing editors or SDKs, and keep generated builds/caches out of the source-of-truth tree.

## 6. Free tools, cloud workflow, and asset licensing

### Zero-cash tool stack (proposed)

| Need | Candidate | Constraint |
|---|---|---|
| 3D engine | Godot 4.x stable | Preserve MIT and third-party notices |
| 3D modelling | Blender | Avoid heavy rendering alongside the game editor |
| Code history | Git | Local first; remote backup optional |
| Cloud storage | User-controlled Drive | Keep dated snapshots; don't edit a live project directly inside a sync folder |
| Cloud notebooks | Google Colab free tier | Compute, GPU, runtime and idle limits are not guaranteed |
| AI assistance | Existing AI access | Validate all generated code locally |
| Ads | AdMob later | Integrate only after gameplay stability; use test ad units |
| Publishing | Google Play Console later | Register only when release readiness is established |

Use Colab for batch asset validation, data generation, log analysis, or non-real-time experiments—not as a permanent game editor, guaranteed build farm, GPU renderer, or production server.

### Backup routine

- Before first project changes: initialize Git, add Git ignore rules, and commit a clean baseline.
- After each feature: review diff, run checks, commit with a meaningful message.
- At session end: push to a remote where configured or create a dated local snapshot.
- At milestone completion: archive source excluding caches/builds, upload to off-device storage, and verify that the archive opens.
- Weekly: restore a backup into a temporary folder and confirm that the project opens.
- Before engine/SDK update: create a Git tag and complete backup; change one component at a time.

### Asset license register

Record each non-original asset before it enters a release build.

| Field | Required detail |
|---|---|
| Asset ID and filename | Stable identifier and exact filename |
| Source and creator | Exact download page and creator |
| License | CC0, CC-BY, MIT, custom, etc.; never guess |
| Commercial use | Yes / no / unclear; unclear means do not ship |
| Attribution | Exact credit text and placement |
| Modification / redistribution | Any restrictions |
| Acquired date and version | Provenance |
| Project use | Scene, realm, or build |

Do not rip models, animations, music, or maps from commercial games or videos. Search results are not usage permission. Prefer original assets or sources with clear commercial-use terms. Preserve original license files and acquisition evidence.

## 7. Monetization and global release

### Player-friendly commercial model

Keep the game enjoyable without spending money or watching ads. Consider:
- Rewarded ads for optional hints or non-essential rewards, explicitly chosen by the player.
- Cosmetics such as armour appearance, clothing, sword visuals, and emotes; no gameplay advantage.
- Expansion packs for meaningful new story/realm content.
- Optional supporter bundles with no gameplay advantage.
- Seasonal cosmetics without unfair time pressure.

Do not show ads during combat, cutscenes, dialogue, navigation, or critical mission moments. Never reward ad clicks. Use test ad units during development and approved completion callbacks where relevant. Do not click live ads yourself or ask testers to do so.

Any sample price or revenue model in planning material is a hypothesis, not a forecast. Test regional willingness to pay, store policies, taxes, fees, refunds, and operational costs before launch.

### Release sequence

1. Private testing: stability, controls, device performance, save reliability.
2. Closed test: structured feedback and crash reports.
3. Soft launch: limited audience only if store and privacy rules permit.
4. Public launch: only after onboarding, crash rate, retention, and monetization have been measured.
5. Expansion: add realms only when player data and operational capacity justify it.

Track crash-free sessions, tutorial completion, D1/D7 retention with consistent cohort definitions, session length and quit points, optional ad opt-in/completion, payer conversion/refunds, support reports, and negative reviews.

## 8. Security, privacy, and IP

### Security boundaries

Any client running on a player-owned device can be inspected, modified, unpacked, or reverse-engineered by a sufficiently capable attacker. Obfuscation and asset encryption may deter casual inspection but are not a security boundary.

- Never embed private API keys, service-account keys, signing secrets, or payment credentials in the client.
- Use platform billing and verify entitlements before granting paid items.
- Validate online rewards/currency server-side; never trust a client-reported balance or completion event.
- Use HTTPS/TLS and validate server responses.
- Apply least privilege and rotate exposed credentials.
- Keep admin tools and backend dashboards separate from player builds.
- Accept local-save tampering risk in an offline single-player MVP; do not introduce valuable competitive economies before trusted online validation exists.

### Original IP and privacy

Keep original source models, textures, layered art, and project files in private repositories until intended for release. Use clear contracts/licenses for commissioned art, music, voice acting, or animation. Track asset provenance, creation dates, and rights. Use a distinctive original title, logo, characters, lore, and visual identity; check trademark availability before launch.

Collect only data required by a feature. Avoid contacts, precise location, or unrelated device data. Before global launch, review privacy, consumer-protection, children's privacy, and advertising rules in target markets. Provide a privacy policy, data disclosures, data-request/account-deletion path where required, support contact, age-appropriate settings, and analytics consent/retention rules.

### Incident response

1. Preserve logs and the affected build/version.
2. Revoke exposed credentials and disable compromised services if necessary.
3. Assess which player data or assets may have been exposed.
4. Follow applicable legal, store, and contractual notification obligations.
5. Ship a tested fix and document prevention actions.

## 9. QA, testing, and release checklist

### Quality gates

| Gate | Minimum acceptance evidence |
|---|---|
| Project opens | Clean clone/backup opens without missing files |
| Laptop stability | No repeated crashes, freezes, or overheating warnings under ordinary work |
| Core gameplay | Movement, camera, interaction, and mission state work repeatedly |
| Combat/stealth | Enemy states readable; player can win, lose, and recover without soft locks |
| Save integrity | Save survives app restart; old/corrupt schema has recovery path |
| Android export | Build installs and launches on a real Android phone |
| Performance | Agreed frame-rate/memory budget holds in representative gameplay |
| Accessibility | Text is readable, touch controls reachable, sensitivity adjustable |
| Store readiness | Privacy, permissions, content rating, billing, ads, and listing reviewed |

### Test matrix

| Area | Minimum checks |
|---|---|
| Startup | Cold launch, restart after crash, offline start, low storage |
| Controls | Touch dead zones, camera drag, simultaneous movement/attack, UI safe areas |
| Gameplay | Mission completion, secret discovery, enemy detection, defeat/retry |
| World | Fall detection, boundaries, duplicate triggers, scene transitions |
| Persistence | Save/load, force-close, low storage, old save version |
| Connectivity | Offline play, network loss during sync/purchase, reconnect |
| Commerce/ads | Test purchase, cancel/restore/refund path, test ad callbacks |
| Performance | Frame pacing, memory, battery, heat during ordinary play |
| Security | No client secrets, invalid rewards rejected, entitlements verified |

### Initial performance hypotheses

These are targets to test, not guaranteed outcomes or engine specifications:
- Laptop editor: 1280 × 720 preview and 30 FPS cap where practical.
- Android baseline: 30 FPS on the selected test phone in the representative region.
- Higher-tier devices: optional 60 FPS only if sustained under thermal testing.
- Record actual memory/storage usage; define budgets after the first profiling pass.

### Release checklist

- [ ] Source changes committed and tagged.
- [ ] Backup verified from a clean restore.
- [ ] Project opens from a clean copy.
- [ ] No debug credentials, test keys, or live secrets included.
- [ ] Third-party asset rights and attributions recorded.
- [ ] Engine and third-party notices included where required.
- [ ] Privacy, data safety, permissions, and age/ad settings reviewed.
- [ ] Test ads and purchases remain in development builds.
- [ ] Purchase restore/refund paths tested where applicable.
- [ ] Crash/performance checks completed on real target phones.
- [ ] Store listing, screenshots, support contact, and content rating complete.
- [ ] Rollback/hotfix plan available.

A feature is not complete because code was generated. It is complete only when its acceptance checks pass.

## Official references

- Godot license: https://godotengine.org/license/
- Godot Android export: https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html
- Godot system requirements: https://docs.godotengine.org/en/stable/about/system_requirements.html
- Godot renderer overview: https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html
- Godot 3D performance optimization: https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html
- Godot license compliance: https://docs.godotengine.org/en/stable/about/complying_with_licenses.html
- Unity plans: https://unity.com/products
- Google Colab FAQ: https://research.google.com/colaboratory/faq.html
- Google Play Console registration: https://support.google.com/googleplay/android-developer/answer/6112435
- AdMob rewarded ads: https://developers.google.com/admob/android/rewarded

External rules, versions, fees, and eligibility can change. Verify them on the official sources before acting.
