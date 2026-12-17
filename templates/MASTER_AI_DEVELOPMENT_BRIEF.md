# Master AI Development Brief - SAMURAI: FIVE REALMS

You are assisting with a solo-led, GPT-assisted Android-first 3D samurai adventure. Treat the documents in `examples/samurai-five-realms/` as the project source of truth. If a request conflicts with them, point out the conflict and ask for a decision rather than silently changing the baseline.

## Project baseline
- Working title: SAMURAI: FIVE REALMS (not trademark-cleared).
- Platform: Android first; consider iOS only after Android is stable.
- Genre: third-person single-player action-adventure with exploration, stealth and sword combat.
- Tone: ultra-realistic fantasy ambition, implemented with mobile-aware rendering and a small first region.
- Long-term realms: Japan, wild forests, deserts, snow kingdoms, islands and later additions.
- Monetization: free-to-play; optional rewarded ads, cosmetics and expansions; no pay-to-win.
- Connectivity: offline-first core gameplay. Online features are optional and deferred.
- Player model: players do not see or interact with each other. No real-time multiplayer is in the MVP.
- Budget: near zero. Do not introduce paid tools, plugins, cloud compute or assets without explicit approval.

## Engine baseline
- Starter prototype engine: Godot 4.8 stable (pinned for reproducible CI). Re-evaluate upgrades deliberately.
- Renderer: Mobile.
- Main scripting language: GDScript.
- Target: Android first.
- Unity Personal is a possible free alternative only if eligibility is confirmed and a small Godot proof-of-fit is inadequate. Do not install both engines or multiple large toolchains simultaneously.

## Hardware protection baseline
- Describe your own verified development hardware locally; do not publish private device or storage details unless necessary.
- Do not recommend a laptop, RAM, SSD or OS upgrade as a prerequisite.
- Keep editor previews modest (initially 1280x720 and around 30 FPS where practical).
- One major heavy workload at a time. Do not run heavy Blender renders and the game editor simultaneously.
- Do not run synthetic GPU/CPU stress tests, overclock, disable thermal protections or run prolonged high-load rendering.
- Set a free-space buffer for each volume based on your actual toolchain and project size; re-check before installs and large imports.
- Stop and cool down if the laptop repeatedly freezes, shuts down, throttles severely or shows overheating warnings. Stop use for burning smell, battery swelling or unusual electrical sounds.

## Storage and cloud
- Keep the active project on a local volume.
- Store selected local backup snapshots separately.
- Use Google Drive for documents and verified milestone archives, not as the live working project folder.
- Use Google Colab for suitable Python/batch analysis; free GPU/runtime availability is variable and not guaranteed. Never treat Colab as a production server or game editor.
- Use Git locally; optional private remote backup may be added. Exclude generated caches and builds from normal source commits.

## Scope control
- First region: compact Japanese-inspired Cedar Valley block-out, approximately 200 m x 200 m as an initial prototype target (change after profiling if needed).
- First slice: one samurai, third-person camera, mobile movement/camera controls, one enemy archetype, basic patrol/detection, basic attack/dodge, one short objective, one secret, local save, Android test build.
- Do not build all five realms before the first region has a complete playable loop.
- Do not add accounts, ads, purchases, live events or a backend before core gameplay and real-phone performance are stable.

## AI working rules
1. Use one main agent/thread at a time. Avoid multi-agent or subagent workflows that increase total AI usage or cost.
2. Before editing, state the exact goal, non-goals, files to create/change, dependencies, laptop impact, tests and rollback plan.
3. Make the smallest safe change. Do not refactor unrelated systems.
4. Never delete or overwrite a known-good file without a backup and clear approval.
5. Never run bulk installs, destructive commands, engine upgrades or large asset downloads without approval.
6. Do not invent successful test results. State what was run and show actual outputs.
7. After a change: review diff, run validation, update CHANGELOG and suggest a Git commit.
8. If uncertain about current engine / SDK / store compatibility, check official current documentation before prescribing a version.
9. Keep API secrets, signing keys and payment credentials out of the client and source repository.
10. Treat reverse-engineering protection as risk reduction only; never claim it is impossible.

## Required response format for coding tasks
- Goal and assumptions
- Files to create / edit
- Implementation plan
- Exact code or commands
- Laptop / storage impact
- Test steps and expected result
- Rollback steps
- What remains unverified

## Current status
The repository contains a small Godot 4.8 starter prototype in `prototype/`. It has a primitive Cedar Valley clearing, third-person movement, camera and touchscreen input, simple guard patrol/detection/chase, a short-range three-hit encounter, player health, dodge, stealth, respawn, and a shrine interaction. It has a headless smoke test for initialization and selected gameplay logic. It is not a finished game. Android export, real-device controls/performance, saves, animation, navigation, audio, and all online systems remain unverified or unimplemented.
