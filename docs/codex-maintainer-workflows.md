# Codex maintainer workflows

This repository includes optional, repository-specific Codex workflows for repeatable maintenance. They support careful verification and review; they do not replace human maintainer decisions or the existing CI checks.

## What is included

- [`AGENTS.md`](../AGENTS.md): concise project context, validation commands, scope boundaries, and security rules.
- [Godot change verification skill](../.agents/skills/godot-change-verification/SKILL.md): a repeatable, evidence-first process for changes to the prototype, validators, data, and CI.
- [Read-only PR review prompt](../.github/prompts/codex-pr-review.md): a focused review contract that treats PR content as untrusted.
- [Manual Codex PR review workflow](../.github/workflows/codex-pr-review.yml): an optional workflow that produces a downloadable review report without posting comments or modifying the PR.

## Use the verification skill locally

When Codex is working in this repository and a task changes Godot runtime code, project data, validation scripts, or CI, invoke:

`$godot-change-verification`

The skill runs or requests the repository's documented checks, marks unavailable checks as NOT RUN, and distinguishes headless CI from desktop and physical-device validation.

Before preparing a tagged release, follow [the publishing checklist](publishing-checklist.md). A release review must not claim Android readiness without a real device test report.

## Optional manual Codex pull-request review

The workflow is deliberately **manual-only**. It does not run for every pull request.

### One-time setup

1. Create an OpenAI API key only if you intend to use this workflow.
2. Add it to the repository as an Actions secret named `OPENAI_API_KEY`.
3. Understand that this uses the OpenAI API and may incur API charges. A ChatGPT Pro subscription does not itself create an API key or automatically provide API credits.
4. Keep the secret private. Never put it in a workflow file, prompt, issue, or repository variable.
5. Review the [official Codex GitHub Action security guidance](https://github.com/openai/codex-action/blob/main/docs/security.md) before enabling the workflow.

### Run a review

1. Open the repository's Actions tab.
2. Select **Codex read-only pull request review**.
3. Choose **Run workflow** on the `main` branch.
4. Enter the number of an open pull request targeting `main`.
5. Download the resulting `codex-pr-review-N` artifact from the completed run.

### Security boundaries

- Only a maintainer-triggered `workflow_dispatch` run from `main` is supported.
- The workflow currently accepts same-repository pull-request branches only. Fork-based PRs remain subject to normal human review.
- GitHub token permissions are read-only.
- The Codex action is pinned to an immutable commit and runs with `permission-profile: ":read-only"` and `safety-strategy: drop-sudo`.
- The action is the final step in its job. A separate job without secrets stores the report artifact.
- Codex receives no permission to edit files, push branches, post PR comments, or merge changes.
- The prompt tells Codex to treat PR content as untrusted and not to execute repository code, tests, scripts, package managers, or network operations.
- The report is advisory. A maintainer must verify each finding and run the relevant tests independently.

## What this does not prove

Adding these files does not prove that Codex has been run, that the review is accurate, that a vulnerability has been found or fixed, or that the repository has gained external adoption. The first successful manual run and subsequent maintainer use should be recorded truthfully. Existing documentation and Godot CI remain separate validation gates.

## References

- [OpenAI: Using skills to accelerate OSS maintenance](https://developers.openai.com/blog/skills-agents-sdk)
- [OpenAI Codex GitHub Action](https://github.com/openai/codex-action)
- [Codex GitHub Action security guidance](https://github.com/openai/codex-action/blob/main/docs/security.md)
- [Codex for Open Source programme](https://developers.openai.com/community/codex-for-oss)
