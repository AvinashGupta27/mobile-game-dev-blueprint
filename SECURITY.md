# Security policy

## Scope
This repository is currently a documentation and template project. It does not ship a game client, service, backend, or account system.

## Reporting
Do not publish credentials, exploit details involving other people's systems, or personal data in a public issue. Use GitHub private vulnerability reporting if enabled. Otherwise contact the repository owner privately through the contact method on the GitHub profile.

## Maintainer guidance
- Never commit API keys, signing keys, service credentials, or private player data.
- Revoke and rotate exposed secrets immediately.
- Review dependencies and GitHub Actions before adding them.
- Treat local-save tampering and client-side obfuscation honestly; neither is a robust trust boundary.
- Document affected versions, impact, mitigations, and release notes without exposing users.
