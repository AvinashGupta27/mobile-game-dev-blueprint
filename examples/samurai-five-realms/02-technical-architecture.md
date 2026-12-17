# SAMURAI: FIVE REALMS (working title)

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
