# SAMURAI: FIVE REALMS 

Project Charter & Executive Brief

> DOCUMENT 00  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Executive decision

Build a mobile-first, third-person, single-player open-world fantasy adventure for Android first, using an offline-first design and optional online services. The planned playable roster is **five distinct female characters**. Every character can equip every outfit from one shared wardrobe. The commercial model is free-to-play with optional rewarded advertising and cosmetic / expansion purchases. Prove the game through a compact, polished vertical slice before expanding the five-realm world.

> Core principle
> Build a small region that is genuinely enjoyable before expanding the map. Protect the laptop, preserve the source code, and prove performance on real phones before adding more content.

## 2. Confirmed project constraints

| Area | Confirmed baseline |
| --- | --- |
| Platform | Android first; iOS only after the Android version is stable and a Mac/iOS build path is available. |
| Camera / genre | Third-person 3D open-world fantasy action-adventure with exploration, traversal, optional stealth and combat. |
| Art direction | High-detail fantasy character rendering; five distinct female identities, owner-approved outfits, and scalable mobile visual quality. *Rise of the Ronin* is a broad rendering-quality reference only, not a source for copied designs. |
| World vision | Japan, forests, deserts, snow kingdoms, islands and additional realms later. |
| Access / revenue | Free-to-play; optional purchases and optional rewarded ads. |
| Audience | Worldwide. |
| Connectivity | Offline-first single-player; online only for optional accounts, cloud sync, purchases, ads and events. |
| Team / budget | Solo-led, GPT-assisted; near-zero cash budget; no laptop or system upgrade planned. |
| Concurrent players | Players do not meet in the world. No real-time multiplayer simulation is planned for MVP. |

## 3. Hardware baseline

| Component | Current machine | Project implication |
| --- | --- | --- |
| Laptop | mid-range Windows laptop (exact model intentionally omitted) | Keep workloads conservative; no upgrade assumed. |
| CPU | laptop-class mobile CPU (exact model intentionally omitted) | Suitable for small-scope development and scripting. |
| GPU | mid-range mobile GPU plus integrated graphics (exact models intentionally omitted) | Use modest editor quality; do not target high-end desktop rendering in the editor. |
| RAM | 16 GB RAM baseline (adapt to your machine) | Close other heavy apps; limit imports and editor concurrency. |
| OS | Windows (example environment; verify your own supported version) | Use official stable Windows-compatible tools; do not change OS. |
| Free space | Measure available capacity on each volume before installing tools | Do not treat separate volumes as one disk; preserve a project-appropriate free-space buffer. |

## 4. Recommended first technology decision

Provisional engine: Godot 4.x with the Mobile renderer and GDScript. This is selected for a strict zero-engine-cost objective: Godot is MIT-licensed and may be used commercially, provided its license notice and third-party notices are included. This is a provisional decision, not a claim that Godot can match every high-end proprietary engine feature.

Unity Personal is a legitimate free alternative for eligible users under Unity’s published financial eligibility rules. We will not pay for Unity; if the first Godot proof-of-fit fails, we can compare Unity Personal without purchasing a paid plan. Do not install both engines until the first small benchmark is complete.

## 5. First success definition

- A small Japanese-inspired test region loads and runs without crashing on the laptop.
- The five-character direction has five separately approved identity sheets, with the first production character used to validate the full rig / garment pipeline before scaling.
- Every approved outfit can be equipped by all five characters through a shared wardrobe; outfit fit is verified across the full roster.
- A third-person character can move, rotate the camera, interact and complete one short objective.
- A simple enemy can patrol, detect the player and enter combat.
- The same scene exports to Android and is tested on at least one actual Android phone.
- The project can be restored from Git and a separate Google Drive backup.
- No payment, ad SDK, analytics SDK or always-online requirement is present in the first prototype.

## 6. What is not promised

- Five large realms, photorealistic AAA graphics, 100,000 simultaneous online sessions or perfect anti-reverse-engineering are not first-release commitments. The five-character playable roster is a separate planned requirement, not the same thing as five world realms.
- A free cloud tier is not guaranteed to provide continuous GPU compute or production hosting.
- A game cannot be made impossible to copy or reverse-engineer; protection is risk reduction, not an absolute guarantee.

## Official references

[S1] Godot Engine license - https://godotengine.org/license/

Godot is MIT-licensed; commercial use is allowed, with the required copyright and license notice.

[S7] Unity plans and eligibility - https://unity.com/products

Unity Personal eligibility and financial thresholds; verify eligibility before using Unity.

[S8] Google Colab FAQ - https://research.google.com/colaboratory/faq.html

Free compute availability and usage limits are dynamic and not guaranteed.

## 7. Character, outfit and physics direction

The planned roster is five female characters with individually authored facial identity, body proportions, hair and personality. Any character can wear any outfit in the shared wardrobe. The owner-supplied outfit references are exact design references and must not be casually modified, simplified or recoloured during production garment construction. Hair, cloth, accessories and environmental wind must respond convincingly to movement, gravity and airborne motion while remaining within tested mobile budgets. See [character and wardrobe requirements](09-character-roster-and-wardrobe.md) and [physics requirements](../../docs/character-physics-and-clothing.md). These are design requirements, not completed production assets or implemented simulations.
