# Maintainer roadmap: from documentation to adoption

This roadmap is designed to earn trust and repeat use. It does not promise a number of stars. Do not buy stars, run star exchanges, mass-spam communities, or publish fake usage claims.

## Stage 0 — Publish a trustworthy documentation baseline

- [x] Provide a root README with purpose, audience, scope, limitations, and navigation.
- [x] Convert the nine source planning documents to editable Markdown.
- [x] Include reusable project, AI-task, asset-license, bug-report, feature-spec, changelog, decision, and work-session templates.
- [x] Add contribution, security, code-of-conduct, license, and citation files.
- [x] Generalize personal machine and storage details for public release.
- [x] Create a public repository and publish the documentation baseline.
- [x] Add a dependency-free Markdown path / anchor validator and GitHub Actions workflow.
- [x] Add repository settings and publishing checklists.
- [x] Add a community growth plan focused on useful content and real adoption.
- [x] Publish the source-level prototype audit and a single feature-status ledger.
- [x] Fix fall recovery, player death lock, guard return-to-home, camera pitch, tree/torii collision, and guard raycast visibility.
- [x] Extract world construction from GameRoot and add JSON-driven guard/mission tuning.
- [x] Add performance-budget, asset-pipeline, implementation-architecture and regional compliance worksheets.
- [x] Add benchmark, filled feature-spec, bug-report and example asset-license templates.
- [ ] Add repository topics and enable Discussions in GitHub Settings (manual administrator action still required).
- [x] Add concise repository-wide Codex instructions and a repository-specific Godot verification skill.
- [x] Add an optional, maintainer-triggered, read-only Codex PR review workflow.
- [ ] Configure the optional `OPENAI_API_KEY` Actions secret only if API billing/credits are available and the maintainer wants to run the workflow.
- [ ] Execute the first Codex PR review and record the actual report and human verification; workflow files alone are not evidence of usage.

## Stage 1 — Prove the first technical decision

- [x] Add a separate Godot starter project under `prototype/`.
- [x] Pin the sample to Godot 4.8 stable and document the official download source.
- [x] Implement a placeholder Cedar Valley environment, third-person controller, camera, keyboard input, and touchscreen controls.
- [x] Add a simple guard patrol / detection / chase behaviour, a short-range three-hit encounter, player health, dodge, stealth, and a shrine interaction objective.
- [x] Add CI for headless project import and scene/player/guard/objective initialization.
- [ ] Verify the prototype opens and feels correct in the desktop editor on the maintainer's laptop.
- [ ] Export to Android, install on at least one real phone, and publish actual logs and measurements.

## Stage 2 — Publish evidence, not marketing claims

- [ ] Test on at least one real Android phone and document model, OS, graphics settings, test scene, and limitations.
- [ ] Add profiling methodology and a measured report for frame pacing, memory, battery / thermal observations, and crashes.
- [ ] Include screenshots or a short capture from a genuine running build.
- [ ] Track each test as Pass / Fail / Not Run.

## Stage 3 — Make the repository useful to outsiders

- [ ] Publish a tagged prototype release only after local editor and Android device validation.
- [ ] Create `good first issue` items and answer contributor questions promptly.
- [ ] Invite contributions around docs, localization, device test reports, and safe performance improvements.
- [ ] Publish a tutorial showing how to adapt the blueprint to a different genre.
- [ ] Add translations only when a maintainer can review them.

## Stage 4 — Build durable maintainer signals

- [ ] Make small, useful releases with changelogs.
- [ ] Review issues and pull requests consistently; close stale items with explanations.
- [ ] Track real adoption signals: forks, external issue reports, independent projects using the templates, merged outside contributions, and reproducible test reports.
- [ ] Keep dependencies, security, licenses, and references current.

## What matters more than a star target

A high star count can help discovery, but it does not prove that a repository is maintained or useful. The strongest next milestone is a reproducible starter prototype with an actual Android test report. This is what turns the planning pack into a software project others can evaluate and build upon.
