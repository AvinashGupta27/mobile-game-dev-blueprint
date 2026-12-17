# SAMURAI: FIVE REALMS (working title)

Roadmap & GPT Development Workflow

> DOCUMENT 03  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Working method

Use one main AI-assisted development thread / agent at a time. GPT may draft code, tests, architecture notes and review checklists, but changes are not accepted until they run locally and pass the stated checks. Avoid multi-agent workflows that increase total token, quota or credit use.

## 2. Milestone roadmap

| Phase | Deliverable | Exit gate |
| --- | --- | --- |
| 0 - Protect & prepare | Backup plan, Git repo, Drive folder, project docs, laptop baseline | A restore test succeeds; no tools installed without checking available space. |
| 1 - Engine proof-of-fit | Small Godot project, one 3D test scene, player capsule, camera, Android export test | Editor stable on laptop; Android test installs and runs on a real phone. |
| 2 - Core controller | Third-person movement, camera drag, touch UI, settings | Controls are readable and responsive; no repeated crashes. |
| 3 - Combat & stealth | One enemy, patrol / detection, attack, dodge, hit feedback | One encounter is playable and understandable. |
| 4 - Cedar Valley slice | Small environment, shrine, river, camp, hidden route | Player can explore, find a secret and finish one short objective. |
| 5 - Save / polish | Local save, UI feedback, audio, performance tiers | Save survives app restart; test build meets baseline target on phone. |
| 6 - Closed test | Small invited test cohort, crash reports, player feedback | Critical issues fixed; players understand first 10 minutes. |
| 7 - Online commerce | Optional accounts, cloud sync, rewarded ads and cosmetic purchases | Store-policy and privacy review complete; test transactions pass. |
| 8 - Expansion | More regions and content | Only proceed if retention, device coverage and budget justify expansion. |

## 3. The first 10 work sessions

1. Confirm the engine decision and read the current stable-version download and Android export guide.
2. Create the local Git repository and a first empty project; commit the clean baseline.
3. Build a small static test environment and record editor memory / temperature / stability observations.
4. Add a third-person placeholder character and follow camera.
5. Add mobile movement and camera touch controls.
6. Export a test APK and install it on a real Android phone.
7. Add one basic enemy patrol and a simple detection state.
8. Add one short interaction / mission trigger and local save.
9. Profile the same scene on laptop and phone; reduce expensive features if needed.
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
