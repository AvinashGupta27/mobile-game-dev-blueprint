# SAMURAI: FIVE REALMS 

Technical Architecture

> DOCUMENT 02  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Architecture decision record

| Decision | Current baseline | Reason / qualification |
| --- | --- | --- |
| Engine | Godot 4.x stable | MIT-licensed, commercial use permitted; no engine royalty. Re-check license notices at distribution. |
| Renderer | Mobile renderer | Mobile-first; fewer features than Forward+, with a simpler performance target. |
| Primary scripting | GDScript | Avoid dependence on experimental Android C# export support for the first prototype. |
| Target | Android first | Test the actual phone early; iOS is a later separate build path. |
| World model | Single-player local simulation | No players meet; no per-player dedicated game server for MVP. |
| Backend | Deferred until needed | Do not create a paid backend or always-online dependency during prototype. |
| Versioning | Git locally + private remote optional + Drive snapshots | Code history and off-device recovery are separate protections. |

## 2. High-level system layout

| Layer | Responsibilities | MVP approach |
| --- | --- | --- |
| Presentation | HUD, menus, camera, settings | Local UI; touch-first layout. |
| Gameplay | Movement, combat, stealth, interaction, AI | All simulated locally. |
| World | Region scenes, landmarks, environment triggers | One compact scene; later split into region chunks. |
| Content data | Items, missions, dialogue, tuning values | Data-driven resources / JSON with schema version. |
| Persistence | Player progress, settings, checkpoints | Local save file with validation and backups. |
| Online adapters | Auth, cloud save, purchases, rewarded ads | Interfaces planned; integrate only after core game is stable. |
| Telemetry | Crash/performance and retention metrics | Privacy-minimal; consent and store policy review before release. |

## 3. Suggested project tree

```text
SAMURAI_OPEN_WORLD/
  project.godot
  scenes/
    boot/  menus/  player/  enemies/  realms/
  scripts/
    core/  player/  combat/  stealth/  quests/  save/  ui/
  assets/
    characters/  environments/  materials/  audio/  ui/
  data/
    quests/  items/  dialogue/  tuning/
  addons/
  tests/
  docs/
  LICENSES/
  exports/           (generated; not source of truth)
  .gitignore
```

## 4. Local-first gameplay and optional online services

The client must be fully playable offline for the core loop. Online connectivity is only required when the player chooses a feature that genuinely needs it: account sign-in, cloud sync, platform purchase flow, rewarded advertisement, or a future limited-time event.

| Feature | Local / online | Design rule |
| --- | --- | --- |
| Movement, exploration, combat, stealth | Local | Never require an internet round-trip for responsive moment-to-moment play. |
| Missions and story | Local | Core story state saved locally. |
| Cloud save | Online optional | Conflict resolution and account linking must be designed before release. |
| Purchases | Platform online | Use official store billing; validate purchase state before granting entitlements. |
| Rewarded ads | Online optional | Player opts in; reward only after verified completion callback / server validation where applicable. |
| Events / leaderboards | Online optional | Defer; no shared-world simulation in MVP. |

## 5. What 100,000 concurrent players means

Because players do not see or interact with one another, 100,000 people playing at once does not mean 100,000 game-world simulations must run on servers. Core simulation runs on each phone. However, accounts, cloud saves, purchase entitlements, analytics and ad requests can still create backend load. Before attempting that scale, measure request rates, design rate limits and caching, test failure recovery, and obtain a cost forecast. This project does not claim 100,000-player capacity until a load test proves it.

## 6. Performance design for mobile

- Use baked lighting for static environment geometry; retain limited dynamic lighting for the player and key effects.
- Use LODs, frustum / occlusion culling, object pooling and MultiMesh for repeated foliage where supported by the chosen renderer.
- Limit transparent overdraw, large particle systems, shadow-casting lights and post-processing.
- Compress textures and use sensible texture sizes; do not ship source-resolution art for every asset.
- Load region chunks deliberately; avoid keeping every realm and all high-resolution assets resident at once.
- Use adaptive graphics tiers and a 30 FPS baseline target; aim for 60 FPS only on devices that can sustain it.

## 7. Save-data model

- Store schema_version, player settings, checkpoint, unlocked items, mission flags and progression IDs.
- Write saves atomically: write temporary file, validate, then replace the previous file.
- Keep at least one previous valid local save until the new save is confirmed.
- Never store API secrets, payment credentials or private signing keys in the game client.

## 8. Five-character, shared-wardrobe and simulation architecture

The game direction includes five female playable characters with distinct permanent identities and one shared wardrobe. This is a planned architecture requirement; the current starter prototype does not implement it.

### Character identity layer
- Keep character identity data separate from equipment data.
- Each character owns stable identifiers for face, body proportions, hair identity, voice/personality metadata and animation profile.
- Prefer a shared humanoid skeleton / animation contract where feasible, with per-character corrective deformation or retargeting where necessary.
- Do not reduce five characters to colour swaps of one face or body.

### Shared wardrobe layer
- Store outfit definitions once in a shared catalogue. Each character stores only equipped item IDs and appearance choices.
- Outfit compatibility defaults to all five characters.
- Use common attachment slots and author garment fitting for the full approved body-proportion range.
- Keep hair, headwear, jewellery, footwear, garments and accessories as independently managed slots with collision / clipping rules.
- Validate every outfit-character pair. With five characters and 19 initial outfit references, the first compatibility matrix contains 95 pairings; this is a test target, not an implementation claim.
- Preserve the approved source design when constructing 3D garments. Rights and provenance must be recorded before any reference image or derived production asset is published or shipped.

### Motion and physics layer
- Feed locomotion state, character velocity, acceleration, airborne state and a shared environmental wind signal into hair / cloth / accessory simulation.
- Distinguish deformable cloth from rigid or semi-rigid ornaments such as jewellery, chains, hairpins, crystals and feather structures.
- Use proxy collision, controlled simulation frequency and distance-based quality tiers. Avoid assuming full-resolution per-strand hair and full-garment simulation is viable on all phones.
- Provide stable fallbacks for low-power devices and low-frame-rate conditions.
- Define measurable budgets only after profiling representative Android hardware.

### Dependency order
1. Lock skeleton, body proportions and attachment conventions.
2. Validate one character and one demanding outfit through movement and simulation.
3. Generalise the asset pipeline and validate the remaining four characters.
4. Run the full outfit compatibility matrix and regression checks.
5. Profile device tiers, tune quality settings and document visual trade-offs.

## Official references

[S1] Godot Engine license - https://godotengine.org/license/

Godot is MIT-licensed; commercial use is allowed, with the required copyright and license notice.

[S2] Godot Android export guide - https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

Android export setup, including OpenJDK 17 and Android SDK requirements.

[S3] Godot system requirements - https://docs.godotengine.org/en/stable/about/system_requirements.html

Editor and target-device requirements; figures depend on renderer and project complexity.

[S4] Godot renderer overview - https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html

Forward+, Mobile and Compatibility renderer trade-offs.

[S5] Godot 3D performance optimization - https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html

Mobile-friendly practices such as baked lighting, instancing and limiting animation cost.

[S6] Godot license compliance - https://docs.godotengine.org/en/stable/about/complying_with_licenses.html

Include Godot and third-party license notices; asset licenses still need separate tracking.
