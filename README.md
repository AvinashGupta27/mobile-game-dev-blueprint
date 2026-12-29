<div align="center">
  <img src="assets/blueprint-mark.svg" alt="Mobile Game Dev Blueprint mark" width="132" />
  <h1>Mobile Game Dev Blueprint</h1>
  <p><strong>A practical, mobile-first blueprint for planning an ambitious indie game without an ambitious budget.</strong></p>
  <p>
    <img src="https://img.shields.io/badge/status-prototype%20scaffold-blue" alt="Prototype scaffold" />
    <img src="https://img.shields.io/badge/platform-Android%20first-2ea44f" alt="Android first" />
    <img src="https://img.shields.io/badge/engine-Godot%204.8%20stable-478cbf" alt="Godot 4.8 stable" />
    <img src="https://img.shields.io/badge/license-MIT-yellow" alt="MIT license" />
    <a href="https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml"><img src="https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml/badge.svg" alt="Documentation checks — click to view latest verified run" /></a>
    <a href="https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/godot-smoke-test.yml"><img src="https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/godot-smoke-test.yml/badge.svg" alt="Godot prototype smoke test — click to view latest verified run" /></a>
  </p>
</div>

> **Build the smallest playable world first. Prove it on a real phone. Expand only when the evidence says it is ready.**

This repository is an open, reusable planning kit for solo developers and small teams building mobile-first 3D games under tight hardware and budget constraints. It combines a structured project blueprint with a worked example: **SAMURAI: FIVE REALMS**, a proposed offline-first, third-person samurai adventure.

**Important status:** this repository includes a small Godot 4.8 starter prototype, not a finished open-world game. It demonstrates a primitive Cedar Valley clearing, third-person movement, keyboard/touch controls, a simple guard encounter, stealth, dodge, player health/respawn, and one shrine-clue objective. It does **not** include an Android APK, real-phone benchmarks, a production save system, multiplayer, or a backend. CI checks project import and runs a headless smoke test; it does not certify mobile-device performance or input feel.

## Why this repository exists

Ambitious indie projects often fail from uncontrolled scope, expensive tool choices, unverified assets, fragile AI-generated changes, or late discovery that a design does not run on target phones. This blueprint turns those risks into explicit decisions, small milestones, reusable templates, and test gates.

It is designed to help developers:

- Reduce a large open-world concept to a testable vertical slice.
- Plan Android-first, offline-first gameplay and defer online services until they are needed.
- Evaluate a zero-engine-cost Godot workflow without assuming that every desktop feature is mobile-ready.
- Use AI coding assistance with scoped tasks, diff review, real validation, and rollback rules.
- Protect constrained hardware through conservative workloads and storage thresholds.
- Track asset provenance, licenses, attribution, security, privacy, QA, and release readiness.

## Who this is for

Solo indie developers, students, hobby teams, and small studios planning a mobile 3D action-adventure or another exploration-heavy game—especially when the project must start with free tools and modest hardware.

## Start here

| Your question | Read this first |
|---|---|
| What exactly are we trying to build? | [Project charter](examples/samurai-five-realms/00-project-charter.md) |
| How do we keep the first release small? | [Game design document](examples/samurai-five-realms/01-game-design.md) |
| How should the systems fit together? | [Technical architecture](examples/samurai-five-realms/02-technical-architecture.md) |
| How do we work with AI without trusting untested output? | [Roadmap and AI workflow](examples/samurai-five-realms/03-roadmap-and-ai-workflow.md) |
| What is the five-character / universal-wardrobe direction? | [Character roster and wardrobe](examples/samurai-five-realms/09-character-roster-and-wardrobe.md) |
| How should hair, cloth and accessory physics work? | [Character physics requirements](docs/character-physics-and-clothing.md) |
| How do we avoid overloading a modest laptop? | [Hardware safety policy](examples/samurai-five-realms/04-hardware-safety-and-storage.md) |
| How do we handle tools and asset rights? | [Tools, cloud and licensing](examples/samurai-five-realms/05-tools-cloud-and-asset-licensing.md) |
| How do we plan a fair business model? | [Monetization and release](examples/samurai-five-realms/06-monetization-and-release.md) |
| What are the security and privacy limits? | [Security, privacy and IP](examples/samurai-five-realms/07-security-privacy-and-ip.md) |
| What must pass before calling a feature complete? | [QA and release checklist](examples/samurai-five-realms/08-qa-testing-and-release.md) |
| How do we use Codex safely for repeatable maintenance? | [Codex maintainer workflows](docs/codex-maintainer-workflows.md) |

For a new project, begin with [Getting Started](docs/getting-started.md), then copy and adapt the [templates](templates/). For engineering detail, see the [implementation architecture](docs/implementation-architecture.md), [prototype audit](docs/prototype-audit-2026-12-17.md), [performance budget](docs/performance-budget.md), and [asset pipeline](docs/asset-pipeline.md). Maintainers can use the [GitHub settings guide](docs/github-settings.md) and [community growth plan](docs/community-growth.md).

## Core principles

1. **Vertical slice before world expansion.** One enjoyable, complete region is more valuable than five empty maps.
2. **Offline-first core loop.** Movement, exploration, combat, missions, and local progression should not depend on a server round-trip.
3. **Real-device proof.** A desktop editor preview is not evidence that a mobile build performs well.
4. **AI output is a proposal, not a test result.** Review the diff, run the project, capture actual logs, and keep a rollback path.
5. **Rights before assets.** “Free download” is not a license. Record the source, creator, license, permissions, and attribution before shipping.
6. **Honest claims.** Do not claim multiplayer, scale, performance, security, or store readiness until there is evidence.

## Example project: SAMURAI: FIVE REALMS

The example describes a wandering samurai exploring a mythic archipelago. Its planned first playable region is **Cedar Valley**, a compact Japanese-inspired area with a forest path, shrine, abandoned camp, river crossing, hidden entrance, and lookout ridge.

The current planning baseline is:

- Android first; iOS is deferred until the Android build is stable.
- Third-person, single-player action-adventure with exploration, stealth, and melee combat.
- Godot 4.8 stable, Mobile renderer, and GDScript are pinned for the starter prototype; the engine decision remains subject to local editor and Android-device validation.
- One compact region, one enemy archetype, one short objective, one optional secret, local save, and an Android test build define the first slice.
- No real-time multiplayer, shared-world simulation, accounts, ads, purchases, or always-online requirement in the MVP.
- Additional realms are a long-term roadmap, not a first-release commitment.

See the [example project status and open decisions](docs/project-status.md) for what is—and is not—validated.

## Repository map

```text
.
├── README.md
├── docs/                         # How to adapt, validate, and maintain the blueprint (including character physics)
├── examples/
│   └── samurai-five-realms/      # Ten editable project-planning documents
├── prototype/                    # Godot 4.8 Cedar Valley proof-of-fit project
├── templates/                    # Reusable project, AI, QA, and asset templates
├── .github/                      # Issue / PR templates and CI workflows
├── assets/                       # Original, hand-authored SVG mark
├── scripts/                      # Documentation and resource-path validation tools
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── SECURITY.md
├── SUPPORT.md
├── CITATION.cff
└── LICENSE
```

## Run the starter prototype

The `prototype/` directory is a small, self-contained Godot project. Open that folder in Godot 4.8 stable and press Run. It uses built-in meshes, GDScript and local JSON content; no paid add-ons or third-party asset packs are required. It includes third-person movement, mouse/touch camera control, responsive touch buttons, a guard FOV and raycast-LOS state machine, attack wind-up/cooldown, player death/input lock, respawn protection, fall recovery, tree/torii collision and a data-driven shrine checkpoint. See [prototype instructions](prototype/README.md) and the [audit remediation record](docs/prototype-audit-2026-12-17.md).

## What is not included

- A production-ready or full open-world game.
- A complete animation rig, navigation system, save system, inventory, quest framework, or production combat system.
- Multiplayer, cloud services, authentication, analytics, ad or billing integrations.
- Verified frame-rate, memory, battery, thermal, or crash-rate measurements on Android devices.
- Rights-cleared commercial game assets, music, animations, or logos.

These are future implementation and validation tasks. There is currently **no Android APK**, no physical-device benchmark, no local save/load, no production animation/combat system, and no store release. CI proves headless project import and selected logic paths only; it does not prove mobile readiness.

## Contributing

Documentation fixes, more precise source references, tested Godot examples, device measurements, translations, and practical templates are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Please label untested ideas as proposals and include reproducible evidence for implementation claims.

If this blueprint saves you planning time, consider starring the repository and sharing the specific part you found useful. Stars are a discovery signal, not a substitute for working examples or maintenance. The repository includes dependency-free Markdown path/anchor and Godot resource-path validators, a documentation CI workflow, and a pinned Godot 4.8 headless import/smoke-test workflow.

## AI assistance and provenance

Some planning material in this repository was drafted and organized with AI assistance, then packaged as editable documentation. AI output is not treated as authoritative evidence: technical versions, licensing, store rules, security assumptions, and performance targets must be checked against current sources and real tests. No AI-generated watermark, generator badge, or third-party brand watermark is embedded in the repository artwork. AI assistance is disclosed rather than misrepresented.

## License and affiliation

The documentation, templates, and original repository artwork are released under the [MIT License](LICENSE), unless a file states otherwise. Third-party tools, engines, assets, and referenced services retain their own terms and licenses. This is an independent community project and is not affiliated with, endorsed by, or sponsored by OpenAI, Godot Foundation, or Unity Technologies.
