# GitHub repository settings guide

Recommendations only; availability depends on GitHub plan and account settings.

## General
- Repository: mobile-game-dev-blueprint
- Visibility: Public
- Suggested topics: godot, game-development, indie-game-development, mobile-game-development, android-game-development, solo-dev, ai-assisted-development, asset-licensing, game-architecture.

## Community
- Enable Issues for actionable bugs and proposals.
- Enable Discussions for questions and show-and-tell if actively moderated.
- Use labels such as good first issue, documentation, needs-reproduction, proposal, and help wanted.
- Keep the owner as sole administrator until trusted maintainers are added.

## Branch safety
- After CI succeeds, require the documentation check for pull requests where branch protection is available.
- Do not require approvals from a reviewer pool that does not exist.
- Disable force pushes and branch deletion on main when branch protection is enabled.

## Security
- Enable Dependabot alerts, secret scanning, push protection, code scanning, and private vulnerability reporting where supported.
- Never commit API keys, signing keys, service credentials, private player data, or release certificates.
- Review third-party GitHub Actions before adding them.

## Releases
- Tag v0.1.0 only after the published tree is complete and CI succeeds.
- Describe it as a documentation-baseline release, not a playable game release.

This guide describes recommendations. It does not assert that any setting has already been enabled.
