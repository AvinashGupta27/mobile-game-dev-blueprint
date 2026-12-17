# Mobile Game Dev Blueprint

> A practical, mobile-first blueprint for planning an ambitious indie game without an ambitious budget.

[![Documentation checks](https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml/badge.svg)](https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions/workflows/docs-check.yml)
![Android first](https://img.shields.io/badge/platform-Android%20first-2ea44f)
![Godot](https://img.shields.io/badge/engine-Godot%204.x%20(provisional)-478cbf)
![License](https://img.shields.io/badge/license-MIT-yellow)

**Build the smallest playable world first. Prove it on a real phone. Expand only when the evidence says it is ready.**

This repository is an open planning kit for solo developers and small teams building mobile-first 3D games under tight hardware and budget constraints. Its worked example is **SAMURAI: FIVE REALMS**, a proposed offline-first, third-person samurai adventure.

> **Current status:** Documentation and workflow baseline only. This repository does not contain a playable game, Godot project, Android APK, tested gameplay code, device benchmarks, or production backend. The engine and performance targets are provisional—not verified results.

## Start here

Read the [complete SAMURAI: FIVE REALMS project blueprint](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md). It consolidates the original nine planning documents into these subjects:

| Subject | Section |
|---|---|
| Project charter, constraints, and success criteria | [Chapter 1](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#1-project-charter) |
| Game vision, gameplay loop, Cedar Valley, and MVP boundaries | [Chapter 2](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#2-game-design) |
| Godot architecture, offline-first design, saves, and performance | [Chapter 3](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#3-technical-architecture) |
| Milestones, AI task contract, and change control | [Chapter 4](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#4-roadmap-and-ai-assisted-workflow) |
| Laptop safety and storage principles | [Chapter 5](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#5-hardware-safety-and-storage) |
| Free tools, backups, and asset licensing | [Chapter 6](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#6-free-tools-cloud-workflow-and-asset-licensing) |
| Player-friendly monetization and global release | [Chapter 7](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#7-monetization-and-global-release) |
| Security, privacy, and IP protection | [Chapter 8](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#8-security-privacy-and-ip) |
| QA, test matrix, and release checklist | [Chapter 9](docs/SAMURAI_FIVE_REALMS_BLUEPRINT.md#9-qa-testing-and-release-checklist) |

For a new project, start with [Getting Started](docs/getting-started.md). Review [project status](docs/project-status.md), [official references](docs/references.md), and the [maintainer roadmap](docs/maintainer-roadmap.md).

## Why this repository exists

Ambitious indie projects can fail from uncontrolled scope, expensive tool choices, unverified assets, fragile AI-generated changes, or late discovery that a design does not run on target phones. This blueprint turns those risks into explicit decisions, small milestones, reusable templates, and test gates.

It is designed to help developers:
- Reduce a large open-world concept to a testable vertical slice.
- Plan Android-first, offline-first gameplay and defer online services until needed.
- Evaluate a zero-engine-cost Godot workflow without assuming desktop features are mobile-ready.
- Use AI coding assistance with scoped tasks, diff review, real validation, and rollback rules.
- Protect constrained hardware through conservative workloads and storage thresholds.
- Track asset provenance, licensing, attribution, security, privacy, QA, and release readiness.

## Core principles

1. **Vertical slice before world expansion.** One enjoyable, complete region is more valuable than five empty maps.
2. **Offline-first core loop.** Core gameplay should not depend on a server round-trip.
3. **Real-device proof.** A desktop editor preview is not evidence that a mobile build performs well.
4. **AI output is a proposal, not a test result.** Review the diff, run the project, capture actual logs, and keep a rollback path.
5. **Rights before assets.** “Free download” is not a license. Record source, creator, license, permissions, and attribution before shipping.
6. **Honest claims.** Do not claim multiplayer, scale, performance, security, or store readiness until evidence exists.

## Example project: SAMURAI: FIVE REALMS

The planned first playable region is **Cedar Valley**, a compact Japanese-inspired area with a forest path, shrine, abandoned camp, river crossing, hidden entrance, and lookout ridge.

The planning baseline is Android-first, third-person, single-player exploration, stealth, and melee combat. Godot 4.x Mobile renderer and GDScript are provisional first proof-of-fit choices. The MVP is one compact region, one enemy archetype, one short objective, one optional secret, local save, and an Android test build. Additional realms are a long-term roadmap, not a first-release commitment.

## Repository layout

```text
.
├── README.md
├── docs/                   # Consolidated blueprint, status, references, and maintainer guides
├── templates/              # Reusable project, feature, asset, and work-session templates
├── assets/                 # Original repository SVG mark
├── scripts/                # Dependency-free documentation validation
├── .github/                # Issue / PR templates, CODEOWNERS, CI workflow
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

Stars are a discovery signal, not a substitute for working examples or maintenance. Please star the project only if you find it useful.

## AI assistance and provenance

Some planning material was drafted and organized with AI assistance, then edited into repository documentation. AI output is not treated as authoritative evidence: technical versions, licensing, store rules, security assumptions, and performance targets must be checked against current sources and real tests. The repository artwork is an original hand-authored SVG; it contains no generator watermark or third-party brand mark. AI assistance is disclosed rather than misrepresented.

## License and affiliation

Documentation, templates, and original repository artwork are released under the [MIT License](LICENSE), unless a file states otherwise. Third-party tools, engines, assets, and referenced services retain their own terms and licenses. This independent community project is not affiliated with, endorsed by, or sponsored by OpenAI, Godot Foundation, or Unity Technologies.
