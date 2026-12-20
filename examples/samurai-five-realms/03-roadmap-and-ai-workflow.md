# SAMURAI: FIVE REALMS 

Roadmap & GPT Development Workflow

> DOCUMENT 03  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Working method

Use one main AI-assisted development thread / agent at a time. GPT may draft code, tests, architecture notes and review checklists, but changes are not accepted until they run locally and pass the stated checks. Avoid multi-agent workflows that increase total token, quota or credit use.

## 2. Milestone roadmap

The roadmap now reflects the owner-approved direction: a mobile open-world fantasy action-adventure with **five female playable characters**, a universal wardrobe, highly detailed outfits, and expressive hair / cloth / movement physics. The existing Godot starter remains a technical proof-of-fit, not the finished game.

| Phase | Deliverable | Exit gate |
| --- | --- | --- |
| 0 — Protect, baseline and repository | Git history, backups, project charter, asset provenance register, hardware baseline | Restore test succeeds; approved scope and current prototype status are recorded. |
| 1 — Engine and controller proof-of-fit | Godot 4.8 prototype, third-person camera, mobile input, basic encounter and one test region | Desktop editor is stable; real Android export and installation are verified before mobile readiness is claimed. |
| 2 — Five-character identity foundation | Five distinct female character identity sheets; face / body / hair design lock; shared humanoid rig strategy; placeholder-to-production replacement plan | Owner approves all five identities; each remains recognisable under the same lighting, expressions and camera tests. |
| 3 — Universal wardrobe and outfit pipeline | Shared wardrobe catalogue; production garment workflow; outfit fitting for all five characters; hair, jewellery, headwear and accessory slots | Every approved outfit can be equipped by every character; compatibility, deformation and clipping checks pass. No outfit is character-locked by default. |
| 4 — Hair, cloth, accessory and wind simulation | Hair secondary motion; cloth layers; rigid accessory dynamics; body collision; shared wind input; quality tiers | Walk / run / turn / jump / fall / land / wind tests pass without severe clipping, jitter or unstable simulation on target devices. |
| 5 — Character movement and combat animation | Locomotion state machine, transitions, grounded and airborne motion, dodge, attacks, hit reactions, landing and interaction animations | All five characters use the shared gameplay animation contract; no character-specific breakage in core movement. |
| 6 — First open-world vertical slice | One polished, compact region; exploration loop; traversal; NPC / enemy encounter; mission, optional discovery and environmental response | A complete beginning-to-end playable session works on a real Android device at the declared graphics tier. |
| 7 — Wardrobe UX, progression and persistence | Character selection, wardrobe UI, shared inventory, per-character equipped loadouts, local save / load, settings and accessibility | Outfit and appearance choices persist independently for all five characters across app restarts; corrupt-save recovery is tested. |
| 8 — Android optimisation and closed test | Graphics tiers, profiling, memory / thermal / battery checks, crash logging, device matrix and invited test | Reproducible device reports meet agreed frame-pacing, memory and stability budgets; critical issues are resolved. |
| 9 — World expansion and optional online services | Additional regions, quests, cosmetics and only later optional cloud / account / commerce services | Expand only after the first region has real-device evidence and scope / budget approval; online features receive security and privacy review. |

### Phase sequencing rules

- Build the shared skeleton, character proportions and clothing attachment conventions before mass-producing outfits.
- Build a single vertical-slice character first to validate rig, material, hair, clothing and physics pipelines; then scale the validated pipeline to the other four. This is a production sequence, not a reduction of the planned five-character roster.
- Design the wardrobe as shared data and reusable assets. Every outfit must be tested on all five character bodies; the current reference catalogue is a starting set, not a limit on future content.
- Preserve the supplied outfit references as design constraints. Do not silently recolour, simplify or redesign them during 3D production. 3D garments must be constructed to preserve the reference design while remaining wearable and simulatable.
- Use *Rise of the Ronin* only as a broad benchmark for grounded in-game rendering quality. Do not copy its characters, outfits, assets, animations, story or UI.
- High-fidelity hair and cloth are quality goals, not permission to ignore mobile budgets. Use measured simulation tiers, distance-based simplification and stable fallbacks.
- Do not expand to more regions before the first vertical slice is enjoyable, stable and measured on real devices.

## 3. The first 10 work sessions

1. Confirm the Godot 4.8 proof-of-fit decision and read the official Android export guide.
2. Review the current prototype, create a restore point and commit the clean baseline.
3. Play and audit the Cedar Valley test scene; record editor memory / temperature / stability observations.
4. Finalise five separate female character identity sheets with owner approval.
5. Define common rig, body-proportion ranges, face/hair identity boundaries and attachment slots.
6. Build one representative character and one demanding reference outfit to validate the production pipeline.
7. Prototype shared wardrobe equip/unequip and verify fit on all five character bodies.
8. Prototype hair / cloth / accessory motion for walk, run, turn, jump, fall, land and wind.
9. Export a test APK and profile the prototype on real Android hardware before choosing simulation and graphics tiers.
10. Write a milestone review and decide whether to continue, simplify or change the engine.

## 4. GPT task contract

| Every AI coding request must specify | Required response from AI |
| --- | --- |
| Goal and non-goals | A precise statement of the feature and what must not be changed. |
| Target engine / version | Godot version, renderer and target platform; do not invent compatibility. |
| Files to create or edit | Exact paths; avoid broad refactors. |
| Dependencies | Only essential packages; explain why each is needed. |
| Laptop impact | Expected editor / RAM / GPU / disk impact and a low-resource option. |
| Validation | How to run, what should happen, known edge cases and acceptance criteria. |
| Rollback | Git commit / branch or backup steps before destructive modifications. |

## 5. Change-control rules

- One major feature branch or workstream at a time; keep commits small and named.
- Never overwrite a known-good project without a backup and a Git commit.
- No automatic deletion, bulk import, engine upgrade or package update without review.
- After each feature: run tests, check the diff, update CHANGELOG and commit.
- Do not ask AI to fabricate successful test results; paste actual logs and screenshots for diagnosis.

## 6. Decision gates

- Engine gate: choose based on a working Android test scene, not marketing screenshots.
- Scope gate: no second realm until the first region has a complete gameplay loop.
- Monetization gate: no ads or purchases until gameplay and privacy fundamentals are stable.
- Scale gate: no 100k concurrency claim before backend load testing and cost modelling.
