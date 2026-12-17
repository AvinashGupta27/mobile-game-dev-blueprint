# GitHub publishing checklist

## Repository metadata

**Repository:** `AvinashGupta27/mobile-game-dev-blueprint`  
**Description:** `A practical, mobile-first blueprint for solo indie developers: scope an open-world game, plan Godot architecture, manage AI-assisted development, protect constrained hardware, and ship with licensing, security, and QA checklists.`

**Suggested topics:** `godot`, `game-development`, `indie-game-development`, `mobile-game-development`, `open-world-game`, `game-design-document`, `solo-dev`, `ai-assisted-development`, `asset-licensing`, `android-game-development`, `project-management`, `qa-testing`

## Current publication state

The public repository contains nine editable source-derived planning documents, templates, policy files, a Godot 4.8 starter prototype, and GitHub Actions workflows. Check the live [Actions page](https://github.com/AvinashGupta27/mobile-game-dev-blueprint/actions) for the status of each commit; a successful documentation check does not imply that Android export or physical-device testing has passed.

Still requires a manual GitHub Settings review: topics, Discussions, Wiki, branch protection / rulesets, and available security features. See [GitHub settings](github-settings.md).

## Ongoing release checks

- [ ] Review every new file for personal details, secrets, tokens, signing keys, private links, and private player data.
- [ ] Confirm that you have the rights to publish all contributed text, templates, and assets.
- [ ] Keep the `project-status.md` limitation statement visible.
- [ ] Check external links and dynamic claims.
- [ ] Make sure no private project source, paid asset, or unlicensed game asset is included.
- [ ] Confirm that the selected repository license matches what you intend to grant.

## Recommended GitHub settings

See the full [GitHub repository settings guide](github-settings.md) for the setup sequence and branch-protection caveats.

- Set the repository description and topics above.
- Enable Issues and Discussions; use Discussions for design questions and Issues for actionable defects / proposals.
- Create a tagged release only after reviewing the published files and CI results.
- Enable Dependabot alerts, secret scanning, push protection, and code scanning where supported.
- Enable private vulnerability reporting if the repository exposes security-relevant code later.
- Protect `main` with pull-request review and checks once collaborators or CI are active.
- Add a demo video only after a real build exists.

## README maintenance

Update the README whenever the project scope or proof status changes. Do not add badges for tests, downloads, devices, or release artifacts until those things exist.
