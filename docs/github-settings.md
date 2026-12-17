# GitHub repository settings — audit and remaining actions

## Live repository state checked 17 December 2026

Repository: `AvinashGupta27/mobile-game-dev-blueprint`

| Setting | Observed state | Recommendation / next action |
|---|---|---|
| Visibility | Public | Keep public |
| Default branch | `main` | Keep |
| Issues | Enabled | Keep enabled |
| Discussions | Disabled | Enable in Settings → General → Features if you plan to moderate community questions |
| Wiki | Enabled | Disable unless separate wiki pages will be actively maintained |
| Topics | None configured | Add the topics listed below |
| Branch protection / rulesets | Not verifiable through the connected GitHub integration | Configure manually after CI checks have passed |

This guide distinguishes verified settings from recommendations. The maintainer integration can publish repository files but cannot change repository-level settings or branch protection.

## General metadata

- Name: `mobile-game-dev-blueprint`
- Description: `A practical, mobile-first blueprint for solo indie developers: scope an open-world game, plan Godot architecture, manage AI-assisted development, protect constrained hardware, and ship with licensing, security, and QA checklists.`
- Suggested topics: `godot`, `game-development`, `indie-game-development`, `mobile-game-development`, `open-world-game`, `game-design-document`, `solo-dev`, `ai-assisted-development`, `asset-licensing`, `android-game-development`, `project-management`, `qa-testing`.
- Social preview: use the hand-authored SVG mark or create an original 1280 × 640 banner. Do not present concept art as a real gameplay screenshot.

## Access and collaboration

- Keep the owner as the only administrator until trusted maintainers are added.
- Once branch protection is configured, require pull requests for `main`.
- Require both `Documentation checks / Validate local documentation links` and `Godot prototype smoke test / Import and initialize prototype (Godot 4.8)` before merging when these checks are available.
- Do not require approvals from a reviewer pool that does not exist yet.
- Disable force pushes and branch deletion on `main`.

## Security

- Enable secret scanning, push protection, Dependabot alerts, and private vulnerability reporting where available.
- Never add API keys, signing keys, service credentials, private player data, or release certificates.
- Review third-party GitHub Actions before adding them. Current workflows use official GitHub actions and download the pinned Godot binary from the official Godot release repository.

## Community

- If Discussions is enabled, create `Announcements`, `Q&A`, `Ideas`, and `Show and tell` categories.
- Use Issues for actionable bugs and feature proposals; use Discussions for open-ended questions.
- Pin a `Start here` discussion only after the categories and links are live.
- Add labels such as `good first issue`, `documentation`, `needs-reproduction`, `proposal`, and `help wanted` as they become useful.

## Releases

- `v0.1.0` is the documentation-baseline release.
- `v0.2.0` adds a Godot starter prototype and CI checks, but is not an Android game release.
- Publish a tagged prototype release only after desktop-editor verification and real Android device testing.
