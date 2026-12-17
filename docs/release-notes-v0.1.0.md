# v0.1.0 — Documentation baseline

**Release type:** documentation baseline; not a playable game release.

## Included

- Nine editable planning documents derived from the SAMURAI: FIVE REALMS source pack.
- Reusable project, AI-task, feature-specification, asset-license, bug-report, changelog, decision-log, and work-session templates.
- Public contribution, security, conduct, licensing, and citation policies.
- A dependency-free local Markdown relative-link validator.
- A GitHub Actions workflow for documentation checks.
- A maintainer roadmap, publication checklist, and repository-settings guide.

## Not included

- Godot project files or gameplay source code.
- APK / AAB exports or any installable build.
- Real-device performance measurements.
- Multiplayer, cloud backend, account, ads, analytics, or billing implementations.

## Verification

Run locally:

```bash
python scripts/check_docs.py
```

The documentation check validates local Markdown link targets and heading anchors. It does not certify external sources or validate a game build.

## Next milestone

Create a minimal Godot project, pin the exact engine version, implement a placeholder third-person movement and camera test, then export and test the same scene on one actual Android phone. Publish measured results only after reproducing them.
