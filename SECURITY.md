# Security policy

## Scope

This repository contains documentation, templates, and a small Godot proof-of-fit prototype. It does not include a backend, authentication service, payment integration, or production game.

## Reporting a vulnerability

For security concerns in repository content or future code, use GitHub's private vulnerability reporting feature if it is enabled. Otherwise, contact the maintainer privately through the public contact method listed on the repository owner's GitHub profile. Do not publish secrets, exploit details, or private player data in a public issue.

## Response expectations

The maintainer will acknowledge reports as reasonably possible, assess impact, and coordinate a fix or clarification. Do not assume that a security response-time SLA exists unless the repository publishes one.

## Security rules for future code

- Never commit API keys, signing keys, service-account credentials, passwords, or production tokens.
- Do not put authoritative purchase state or valuable online reward logic in a client-trusted path.
- Validate server-side entitlements if online purchases or rewards are introduced.
- Keep admin tooling separate from player builds.
- Treat obfuscation and asset encryption as deterrents, not security boundaries.
