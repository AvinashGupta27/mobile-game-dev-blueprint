# Getting started

This repository is a planning kit and Godot starter prototype. Use it to make decisions and define acceptance gates before building a large world.

## 1. Fork the blueprint and define your constraints

Write down the target platform, genre, budget, team size, available hardware, storage, offline requirements, and first test device. Do not publish private machine identifiers, account details, personal file paths, or exact storage screenshots in a public project unless there is a clear reason.

## 2. Write a one-page project charter

Start from `examples/samurai-five-realms/00-project-charter.md`. Replace every project-specific assumption. Separate confirmed requirements, provisional choices, and questions that still need evidence.

## 3. Scope a vertical slice

Start from `examples/samurai-five-realms/01-game-design.md`. Define one small region, one player loop, one enemy or obstacle, one objective, and one completion condition. Keep future-world concepts out of the initial acceptance criteria.

## 4. Choose an engine by proof-of-fit

The example uses Godot 4.8 with the Mobile renderer and GDScript as a provisional choice. This is not a universal recommendation. Compare engines using a small test scene on your actual development machine and a real target phone. Use the official engine documentation linked in [References](references.md).

## 5. Protect source and assets

Initialize Git before major changes. Keep backups separate from the active working copy. Use the asset register in `templates/ASSET_LICENSE_REGISTER.csv` for every third-party asset. Do not commit API keys, signing secrets, production credentials, private player data, or generated build caches.

## 6. Use the AI task contract

Copy `templates/MASTER_AI_DEVELOPMENT_BRIEF.md` and the feature-spec template. For each coding task, define the goal, non-goals, exact files, dependencies, hardware impact, validation, and rollback. Treat generated code as unverified until it runs.

## 7. Pass the real-device gate

Do not claim mobile readiness based only on desktop screenshots. Export a minimal build, install it on a real phone, and record controls, frame pacing, memory use, temperature/battery observations, and failures in a reproducible test report.

## 8. Revisit dynamic facts

Engine versions, SDK requirements, free-tier limits, store rules, pricing, and policy details change. Re-check official references before installation and release. The [project status ledger](project-status.md) explains which figures are hypotheses versus validated outcomes.
