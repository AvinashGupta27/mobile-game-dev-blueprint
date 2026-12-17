# SAMURAI: FIVE REALMS 

QA, Testing & Release Checklist

> DOCUMENT 08  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Quality gates

| Gate | Must pass before proceeding |
| --- | --- |
| Project opens | Clean clone / backup opens in the selected stable engine without missing files. |
| Laptop stability | No repeated editor crashes, freezes, overheating warnings or abnormal fan behaviour during ordinary work. |
| Core gameplay | Movement, camera, interaction and mission state work repeatedly. |
| Combat / stealth | Enemy states are readable; player can win, lose and recover without soft locks. |
| Save integrity | Save survives app restart; corrupted / older schema has a safe recovery path. |
| Android export | Build installs and launches on a real Android phone. |
| Performance | Target device holds agreed frame-rate / memory budget in representative gameplay. |
| Accessibility / usability | Text is readable; touch buttons are reachable; sensitivity can be adjusted. |
| Store readiness | Privacy disclosures, permissions, content rating, billing, ads and listing are reviewed. |

## 2. Test matrix

| Test area | Minimum checks |
| --- | --- |
| Startup | Cold launch, restart after crash, offline startup, low storage handling. |
| Controls | Touch dead zones, camera drag, simultaneous movement / attack, UI safe areas. |
| Gameplay | Mission start / finish, secret discovery, enemy detection, player defeat / retry. |
| World | Fall detection, boundary handling, duplicate triggers, scene transitions. |
| Persistence | Save / load, app force-close, low storage, old save version. |
| Connectivity | Offline play, network loss during cloud sync / purchase, reconnect handling. |
| Commerce / ads | Test purchase, cancel, refund / restore path where applicable, test ad callbacks. |
| Performance | Frame pacing, memory, battery / heat over a normal play session. |
| Security | No secrets in client, invalid rewards rejected, entitlement verification. |

## 3. Performance targets (initial hypotheses)

These are project targets to test, not guaranteed outcomes or engine specifications.

| Target | Initial goal |
| --- | --- |
| Laptop editor | 1280 x 720 preview, 30 FPS cap where practical; stable ordinary authoring. |
| Android baseline | 30 FPS on the agreed test phone in the representative region. |
| High-tier phones | Optional 60 FPS only if sustained in thermal testing. |
| Crash rate | No known reproducible crash in release-critical paths. |
| Memory / storage | Record actual use on test hardware; define budgets after first profiling pass. |

## 4. Release checklist

- ☐ All source changes committed and tagged.
- ☐ A verified Drive backup of source, docs and license records exists.
- ☐ Project opens from a clean copy.
- ☐ No debug credentials, test keys or live secrets are included.
- ☐ All third-party assets have commercial-use rights and required attribution recorded.
- ☐ Godot MIT notice and third-party notices are included where required.
- ☐ Privacy policy, data safety, permissions and age / ad settings are reviewed.
- ☐ Test ad IDs are replaced only at the approved release stage; test IDs remain in development builds.
- ☐ Purchase flows, entitlement restore and refunds are tested where applicable.
- ☐ Crash / performance checks completed on actual target phones.
- ☐ Store listing, screenshots, support contact and content rating are complete.
- ☐ A rollback / hotfix plan is available.

## 5. Bug report template

| Field | What to record |
| --- | --- |
| Build / commit | Version number and Git commit ID. |
| Device | Phone model, Android version, graphics preset. |
| Steps | Exact steps to reproduce. |
| Expected / actual | What should happen vs. what happened. |
| Frequency | Always, often, sometimes, once. |
| Evidence | Logs, screenshots, short recording, save file only if safe to share. |
| Severity | Blocker / critical / major / minor / cosmetic. |

## 6. Test discipline

- Do not test on only the laptop: mobile GPU / memory behaviour differs from desktop preview.
- Do not run long stress tests on the laptop. Use ordinary gameplay profiling and stop if the machine behaves abnormally.
- Use test ads and test purchases until production approval; never use personal live-ad clicks as test cases.
- A feature is not complete because code was generated; it is complete only after the acceptance checks pass.

## Official references

[S2] Godot Android export guide - https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

Android export setup, including OpenJDK 17 and Android SDK requirements.

[S3] Godot system requirements - https://docs.godotengine.org/en/stable/about/system_requirements.html

Editor and target-device requirements; figures depend on renderer and project complexity.

[S5] Godot 3D performance optimization - https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html

Mobile-friendly practices such as baked lighting, instancing and limiting animation cost.

[S8] Google Colab FAQ - https://research.google.com/colaboratory/faq.html

Free compute availability and usage limits are dynamic and not guaranteed.

[S9] Google Play Console registration - https://support.google.com/googleplay/android-developer/answer/6112435

Google Play account setup and one-time registration fee.

[S10] AdMob rewarded ads guide - https://developers.google.com/admob/android/rewarded

Rewarded ad implementation and test-ad requirements.


## 7. Starter prototype regression coverage (17 December 2026)

The current Godot headless smoke test now checks:
- Gameplay script parsing and main scene initialization.
- Runtime guard/mission JSON loading and application.
- Presence of tree and torii collision bodies.
- Camera pitch ownership (no duplicate child rotation).
- Player attack cooldown.
- Player death state, input lock and rejection of further damage/actions.
- Respawn restoration and temporary invulnerability.
- Shrine objective completion and checkpoint update.
- Out-of-bounds recovery to the current checkpoint.
- Guard return steering toward the original X/Z home position.
- Raycast line-of-sight with and without an intervening collision obstacle.
- Three-hit guard defeat.

These tests are headless logic checks. They do not simulate interactive movement, every world edge, touch gestures, visual timing, FPS, memory, battery, thermal behaviour or an Android export. See the detailed prototype audit in the docs directory.
