# Regional release compliance matrix — checklist only

This is an issue-spotting worksheet, not legal advice and not a declaration that the project complies with any jurisdiction. Requirements depend on audience, features, data flows, publisher, distribution channel and launch markets. Obtain qualified legal review before a commercial release.

## Current prototype scope

The prototype is local, single-player, and has no account, server, analytics, advertising or billing integration. Do not add data collection simply because this checklist exists. Reassess the matrix when a feature creates a new data flow or commercial mechanism.

## Market review matrix

| Market | Official starting point | Topics to verify before launch | Status |
|---|---|---|---|
| India | MeitY DPDP Rules and notices: https://www.meity.gov.in/documents/act-and-policies/digital-personal-data-protection-rules-2025-gDOxUjMtQWa | DPDP Act/Rules commencement, child-data rules, notice/consent, user rights, safeguards, breach handling, retention, advertising, consumer and payment rules | Not reviewed by counsel |
| EU / EEA | GDPR text: https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng/ ; Commission guidance: https://commission.europa.eu/law/law-topic/data-protection/information-individuals_en | Lawful basis, transparency, rights, controller/processor roles, transfers, child-consent age by Member State, cookies/SDKs, profiling and platform rules where applicable | Not reviewed by counsel |
| United Kingdom | ICO Children's Code: https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/childrens-information/childrens-code-guidance-and-resources/introduction-to-the-childrens-code | UK GDPR, age-appropriate design, likelihood children access the service, privacy defaults, location, notices, parental controls and marketing | Not reviewed by counsel |
| United States | FTC COPPA resources: https://www.ftc.gov/legal-library/browse/rules/childrens-online-privacy-protection-rule-coppa ; 2025 amendment: https://www.govinfo.gov/content/pkg/FR-2025-04-22/pdf/2025-05904.pdf | COPPA triggers, parental consent, third-party SDKs, ad tracking, state privacy/consumer laws, age ratings and advertising rules | Not reviewed by counsel |
| Global / Google Play | Google Play policy centre: https://support.google.com/googleplay/android-developer/topic/9858052 | Target audience, content rating, Data safety, permissions, ads, billing, user data, Families requirements, account deletion where applicable and test-track rules | Not reviewed |

## Feature-trigger review

| Feature being considered | Questions to resolve |
|---|---|
| Crash reporting | What identifiers/diagnostics/IP data does the SDK collect? Can data be minimized and retained briefly? |
| Analytics | What events and identifiers are collected? Is consent required? Can child users be excluded/protected? |
| Advertising | Is tracking or personalized advertising involved? Are child-directed settings/restricted ad treatment required? |
| Accounts | What personal data is necessary? How are access, correction, deletion, retention, security and support handled? |
| Cloud saves | Where is data stored/transferred? How are account and save deletion handled? |
| Purchases | Which store billing APIs and consumer disclosures apply? How are refunds, cancellations, parental approval and entitlements handled? |
| User-generated content/chat | Moderation, reporting, blocking, safety, retention and child protection may become material. None is in the MVP. |

## Evidence to retain

- Target-market list and intended audience/age range.
- Feature inventory and data-flow diagram for every SDK or online feature.
- Vendor contracts, processor terms, data locations, retention terms and security documentation.
- Privacy notice, Data safety answers, consent flows and deletion/contact process where applicable.
- Age rating, child-directed status, advertising treatment, purchase/refund handling and store-policy review.
- Dated legal review and the product version/markets it covered.

Official rules and regulator guidance change. Re-check before each market launch. India's DPDP Rules 2025 contain staged commencement provisions; do not assume every provision starts on Gazette publication day. The UK ICO describes its Children's Code as covering online services such as games likely to be accessed by children. The FTC amended its COPPA Rule in 2025. Confirm applicability from current primary sources rather than copying generic claims.
