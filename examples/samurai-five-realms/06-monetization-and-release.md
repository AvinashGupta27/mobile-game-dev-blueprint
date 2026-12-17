# SAMURAI: FIVE REALMS (working title)

Monetization & Global Release Plan

> DOCUMENT 06  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Commercial model

Launch free-to-play on Android. Monetization is introduced only after the core game is stable and the first region has enough content to satisfy players. The game must remain enjoyable without spending money or watching ads.

| Revenue stream | Example | Guardrail |
| --- | --- | --- |
| Rewarded ads | Optional extra hint, small cosmetic reward or bonus non-essential currency | Player explicitly chooses; never block the main story or essential progression. |
| Cosmetics | Armour appearance, clothing, sword visual effects, emotes | Visual-only; no damage, defence or stealth advantage. |
| Expansion packs | New realm / story chapter | Price and contents are clear; base game remains complete enough to enjoy. |
| Supporter bundle | Cosmetic set, soundtrack / art extras if rights allow | No gameplay advantage. |
| Seasonal content | Optional cosmetic collection | Avoid fear-of-missing-out pressure and unfair time gates. |

## 2. Proposed test prices (not validated)

The following are hypotheses for later store-page and player research, not recommendations to publish immediately. Test willingness to pay, regional pricing and platform rules before setting final prices.

| Offer | Illustrative test range (INR) | Notes |
| --- | --- | --- |
| Small cosmetic | ₹49-₹99 | Entry-level optional purchase. |
| Premium outfit / cosmetic set | ₹149-₹299 | Clear preview; no stats. |
| Story / realm expansion | ₹199-₹499 | Only after a meaningful expansion exists. |
| Supporter bundle | ₹299-₹499 | Optional extras; no pay-to-win. |

## 3. Example gross revenue arithmetic

Illustration only: 100,000 monthly active players with 1% paying and ₹150 average monthly purchase would produce 1,000 purchasers x ₹150 = ₹150,000 gross purchase value for that month, before taxes, platform fees, refunds, ad-network share, hosting, support and other costs. This is arithmetic, not a forecast. Actual payer conversion and spending may be far lower or higher.

## 4. Player-friendly advertising

- Use rewarded ads only where the player sees the reward and chooses to view the ad.
- Never show an ad during combat, a cutscene, dialogue, navigation or a critical mission moment.
- Do not reward players for clicking ads; reward only through the approved ad-completion callback / server-side verification where used.
- Use test ad units during development. Never click live ads yourself or ask testers to click them.
- Offer an ad-free purchase only if store rules and implementation are reviewed; never make the free experience intentionally unbearable.

## 5. Publishing and cost reality

Developing and testing can begin without a paid engine or paid cloud plan. Public distribution still has external requirements and possible costs. Google Play Console currently documents a one-time US$25 registration fee for a developer account. This should be paid only when a release candidate is ready and the account requirements are understood. Taxes, payment settlement, business registration and regional consumer rules need local review before earning revenue.

## 6. Launch sequence

1. Private testing: verify stability, controls, device performance and save reliability.
2. Closed test: collect structured feedback and crash reports from a small cohort.
3. Soft launch: limited regions / audience only if store and privacy requirements permit.
4. Public launch: release after onboarding, crash rate, retention and monetization have been measured.
5. Expansion: build additional realms only when player data and operating capacity justify the cost.

## 7. Metrics worth tracking

| Metric | Why it matters |
| --- | --- |
| Crash-free sessions | Basic quality and device compatibility. |
| Tutorial completion | Whether the opening is understandable. |
| D1 / D7 retention | Whether players return; use cohort definitions consistently. |
| Session length and quit points | Where exploration or onboarding is frustrating. |
| Optional-ad opt-in / completion | Whether rewarded ads feel relevant and fair. |
| Payer conversion / refund rate | Whether purchases are valued and clearly described. |
| Support reports / negative reviews | Find trust, performance and monetization problems. |

## Official references

[S9] Google Play Console registration - https://support.google.com/googleplay/android-developer/answer/6112435

Google Play account setup and one-time registration fee.

[S10] AdMob rewarded ads guide - https://developers.google.com/admob/android/rewarded

Rewarded ad implementation and test-ad requirements.
