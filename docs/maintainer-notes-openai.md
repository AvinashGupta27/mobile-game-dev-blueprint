# Open-source maintainer readiness notes

This note is not a promise of selection into any external programme. Re-check the official programme page before applying or updating an application.

## Current Codex for Open Source guidance

OpenAI's current programme page says applications are reviewed on a rolling basis. It identifies active open-source maintainers as applicants and describes meaningful usage, broad adoption, or clear ecosystem importance as relevant project signals. Evidence of active maintenance can include pull-request review, issue triage, release management, and other ongoing responsibilities.

The current published benefits include:
- Six months of ChatGPT Pro with Codex for day-to-day coding, triage, review, and maintainer work.
- Conditional access to Codex Security for repositories that need deeper security coverage.
- API credits through the Codex Open Source Fund for projects using Codex in PR review, maintainer automation, release workflows, or other core open-source work. API credits are not described as an automatic guaranteed benefit for every selected maintainer.

Official details: https://developers.openai.com/community/codex-for-oss
Application: https://openai.com/form/codex-for-oss/

## Evidence this repository should build

The strongest application is an honest record of actual project use and maintenance. Prioritise:

1. Reproducible desktop and Android validation, with real device details and benchmark methods.
2. Useful tagged releases with changelogs and clear limitations.
3. Timely issue triage with reproduction steps, decisions, labels, and follow-through.
4. Reviewing genuine external pull requests and explaining acceptance or rejection decisions.
5. Evidence that independent developers have used, adapted, tested, or contributed to the blueprint.
6. A clear explanation of how Codex supports core maintenance tasks, not unrelated personal use.

## Current gaps to address

At the last live repository audit on 29 December 2026, the repository was public and its documentation and Godot smoke-test workflows were passing on the current main commit. However, the public repository still had no demonstrated external contributors, no published GitHub Release, and three open issues without discussion. The Godot starter had not been documented as verified on a desktop editor or physical Android device.

These gaps are not a formal programme disqualification. They are evidence gaps that make the project's usage, ecosystem importance, and active-maintenance case harder to demonstrate.

## Codex workflow added to this repository

The repository now includes `AGENTS.md`, a Godot verification skill, and an optional manual read-only Codex PR review workflow. This establishes a repeatable process, but **does not count as demonstrated usage until the workflow is actually configured and run**. See [Codex maintainer workflows](codex-maintainer-workflows.md).

Do not invent adoption metrics, contributors, issue resolutions, user testimonials, device results, releases, or Codex usage. A modest, verifiable maintenance record is stronger than manufactured activity.
