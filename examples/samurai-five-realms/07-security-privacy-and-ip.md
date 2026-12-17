# SAMURAI: FIVE REALMS (working title)

Security, Privacy & IP Protection

> DOCUMENT 07  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Security objective

Protect player accounts, purchases, saved progress, source code and original art against common abuse. The goal is to raise the cost of cheating and copying, not to claim that reverse engineering can be made impossible.

> Non-negotiable truth
> Any game client running on a player-owned device can be inspected, modified, unpacked or reverse-engineered by a sufficiently capable attacker. No AI, encryption switch or code-obfuscation tool can guarantee that this is impossible.

## 2. Security design rules

- Do not embed private API keys, service-account keys, signing secrets or payment credentials in the client.
- Use platform billing and verify purchase entitlements before granting paid items; keep authoritative entitlement records in trusted services where feasible.
- If online rewards or currency are introduced, validate them server-side; never trust a client-reported balance or completion event.
- Use HTTPS/TLS for network requests and validate server responses.
- Use least-privilege service credentials; rotate exposed keys immediately.
- Keep admin tools and backend dashboards separate from player builds.
- Obfuscation, packaged resources and asset encryption can deter casual inspection but are not a security boundary.

## 3. Offline-first risk trade-off

Offline single-player is simpler and more resilient but makes local save tampering harder to prevent. For the MVP, accept this risk rather than forcing always-online gameplay. Do not sell competitive ranks, transferable currency or valuable online rewards in the first release. If valuable purchases are added later, entitlement verification must be online and authoritative.

## 4. Protecting original assets and IP

- Keep original source models, textures, layered art and project files in private repositories and restricted Drive folders.
- Use clear contracts / licenses for any commissioned art, music, voice acting or animation; confirm commercial rights and ownership before payment or release.
- Maintain asset provenance, creation dates, source files and a license registry.
- Use a distinctive original game title, logos, characters, lore and visual identity; check trademark availability before launch.
- Watermarks can help identify leaked preview renders but do not stop extraction of assets from a shipped client.

## 5. Privacy and global launch

- Collect the minimum data required for the feature; avoid contacts, precise location and unrelated device data.
- Before global launch, identify target markets and review applicable privacy, consumer-protection, children’s privacy and advertising requirements.
- Provide a clear privacy policy, data-safety disclosures, account deletion / data request path where required, and support contact.
- Use age-appropriate ad and content settings; do not assume a global audience is adults only.
- Decide analytics consent and retention before adding analytics SDKs.

## 6. Threat and response register

| Threat | Mitigation | Residual risk |
| --- | --- | --- |
| Modified APK / repack | Store distribution, signing, integrity checks where available, user reporting | Pirated copies may still circulate. |
| Cheated local save | Local backup / schema validation; no valuable competitive economy in MVP | Offline local data can be modified. |
| Fake purchase claim | Platform purchase verification and server-side entitlement ledger | Store / backend outages require recovery design. |
| Leaked API key | No secrets in client; least privilege; rotation | Exposed keys can be abused until revoked. |
| Asset extraction | Keep source assets private; package / obfuscate where practical; watermark source previews | Assets in a client can often be extracted. |
| Privacy breach | Data minimization, access control, retention policy, incident plan | No system eliminates all breach risk. |

## 7. Incident response basics

1. Preserve logs and the affected build / version; do not overwrite evidence.
2. Revoke exposed credentials and disable compromised services if necessary.
3. Assess which player data or assets may have been exposed.
4. Follow applicable legal, store and contractual notification duties.
5. Ship a tested fix and document the incident and prevention action.
