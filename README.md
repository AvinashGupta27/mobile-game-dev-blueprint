# Mobile Game Dev Blueprint

> A practical, mobile-first blueprint for planning an ambitious indie game without an ambitious budget.

[![Documentation checks](https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml/badge.svg)](https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml)
![Android first](https://img.shields.io/badge/platform-Android%20first-2ea44f)
![Godot](https://img.shields.io/badge/engine-Godot%204.x%20(provisional)-478cbf)
![License](https://img.shields.io/badge/license-MIT-yellow)

**Build the smallest playable world first. Prove it on a real phone. Expand only when the evidence says it is ready.**

This repository is an open, reusable planning kit for solo developers and small teams building mobile-first 3D games under tight hardware and budget constraints. It includes a worked example: **SAMURAI: FIVE REALMS**, a proposed offline-first, third-person samurai adventure.

> **Current status:** This is a documentation and workflow repository. It does not yet contain a playable game, a Godot project, an Android APK, tested gameplay code, device benchmarks, or a production backend. The engine and performance targets in the example are provisional—not verified results.

## Why this repository exists

Ambitious indie projects can fail from uncontrolled scope, expensive tool choices, unverified assets, fragile AI-generated changes, or late discovery that a design does not run on target phones. This blueprint turns those risks into explicit decisions, small milestones, reusable templates, and test gates.

It is designed to help developers:

- Reduce a large open-world concept to a testable vertical slice.
- Plan Android-first, offline-first gameplay and defer online services until needed.
- Evaluate a zero-engine-cost Godot workflow without assuming desktop features are mobile-ready.
- Use AI coding assistance with scoped tasks, diff review, real validation, and rollback rules.
- Protect constrained hardware through conservative workloads and storage thresholds.
- Track asset provenance, licensing, attribution, security, privacy, QA, and release readiness.

## Who this is for

Solo indie developers, students, hobby teams, and small studios planning mobile 3D action-adventures or exploration-heavy games—especially projects starting with free tools and modest hardware.

## Start here

| Your question | Read this |
|---|---|
| What are we trying to build? | [Project charter](examples/samurai-five-realms/00-project-charter.md) |
| How do we keep the first release small? | [Game design](examples/samurai-five-realms/01-game-design.md) |
| How should systems fit together? | [Technical architecture](examples/samurai-five-realms/02-technical-architecture.md) |
| How do we work with AI without trusting untested output? | [Roadmap and AI workflow](examples/samurai-five-realms/03-roadmap-and-ai-workflow.md) |
| How do we protect a modest laptop? | [Hardware safety policy](examples/samurai-five-realms/04-hardware-safety-and-storage.md) |
| How do we handle tools and asset rights? | [Tools, cloud and licensing](examples/samurai-five-realms/05-tools-cloud-and-asset-licensing.md) |
| How do we plan a fair business model? | [Monetization and release](examples/samurai-five-realms/06-monetization-and-release.md) |
| What are the security and privacy limits? | [Security, privacy and IP](examples/samurai-five-realms/07-security-privacy-and-ip.md) |
| What must pass before release? | [QA and release checklist](examples/samurai-five-realms/08-qa-testing-and-release.md) |

New projects should start with [Getting Started](docs/getting-started.md), then adapt the [templates](templates/). Maintainers should review the [GitHub settings guide](docs/github-settings.md).

## Core principles

1. **Vertical slice before world expansion.** One enjoyable, complete region is more valuable than five empty maps.
2. **Offline-first core loop.** Movement, exploration, combat, missions, and local progression should not depend on a server round-trip.
3. **Real-device proof.** A desktop editor preview is not evidence that a mobile build performs well.
4. **AI output is a proposal, not a test result.** Review the diff, run the project, capture actual logs, and keep a rollback path.
5. **Rights before assets.** “Free download” is not a license. Record source, creator, license, permissions, and attribution before shipping.
6. **Honest claims.** Do not claim multiplayer, scale, performance, security, or store readiness until evidence exists.

## Example project: SAMURAI: FIVE REALMS

The example describes a wandering samurai exploring a mythic archipelago. Its planned first playable region is **Cedar Valley**, a compact Japanese-inspired area with a forest path, shrine, abandoned camp, river crossing, hidden entrance, and lookout ridge.

The current planning baseline:

- Android first; iOS is deferred until Android is stable.
- Third-person, single-player action-adventure with exploration, stealth, and melee combat.
- Godot 4.x Mobile renderer and GDScript are provisional first proof-of-fit choices.
- One compact region, one enemy archetype, one short objective, one optional secret, local save, and an Android test build define the first slice.
- No real-time multiplayer, shared-world simulation, accounts, ads, purchases, or always-online requirement in the MVP.
- Additional realms are a long-term roadmap, not a first-release commitment.

See [project status and open decisions](docs/project-status.md) for what is—and is not—validated.

## Repository map

```text
.
├── README.md
├── docs/                         # How to adapt, validate, and maintain the blueprint
├── examples/
│   └── samurai-five-realms/      # Nine project-specific planning documents
├── templates/                    # Reusable AI, feature, QA, asset, and session templates
├── .github/                      # Issue / PR templates, CODEOWNERS, CI workflow
├── assets/                       # Original hand-authored SVG mark
├── scripts/                      # Dependency-free documentation validation
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── SECURITY.md
├── CITATION.cff
└── LICENSE
```

## What is not included

- A functioning Godot project or gameplay implementation.
- A production-ready world, character controller, combat system, enemy AI, or save system.
- Multiplayer, cloud services, authentication, analytics, advertising, or billing integrations.
- Verified frame-rate, memory, battery, thermal, or crash-rate measurements on Android devices.
- Rights-cleared commercial game assets, music, animations, or third-party logos.

These are future implementation and validation tasks. They must not be inferred from planning documents.

## Contributing

Documentation fixes, more precise source references, tested Godot examples, device measurements, translations, and practical templates are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Label untested ideas as proposals and include reproducible evidence for implementation claims.

If this blueprint saves planning time, consider starring it and sharing the specific part you found useful. Stars are a discovery signal, not a substitute for working examples or maintenance.

## AI assistance and provenance

Some planning material was drafted and organized with AI assistance, then packaged as editable documentation. AI output is not treated as authoritative evidence: technical versions, licensing, store rules, security assumptions, and performance targets must be checked against current sources and real tests. No AI-generated watermark, generator badge, or third-party brand watermark is embedded in the repository artwork. AI assistance is disclosed rather than misrepresented.

## License and affiliation

The documentation, templates, and original repository artwork are released under the [MIT License](LICENSE), unless a file states otherwise. Third-party tools, engines, assets, and referenced services retain their own terms and licenses. This independent community project is not affiliated with, endorsed by, or sponsored by OpenAI, Godot Foundation, or Unity Technologies.
