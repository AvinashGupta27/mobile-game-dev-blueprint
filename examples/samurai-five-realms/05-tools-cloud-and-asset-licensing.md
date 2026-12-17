# SAMURAI: FIVE REALMS (working title)

Free Tools, Cloud Workflow & Asset Licensing

> DOCUMENT 05  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Zero-cash tool stack

| Need | Preferred tool | Use / constraint |
| --- | --- | --- |
| 3D game engine | Godot 4.x stable | MIT license; include required license notice. |
| 3D modelling | Blender | Use for low / medium complexity models; avoid heavy simultaneous rendering. |
| Code history | Git | Local repository first; private remote backup optional. |
| Cloud storage | Cloud storage account | Cloud-storage quota is account-specific; verify available space before backups. |
| Cloud notebooks | Google Colab free tier | Use CPU by default; GPU and runtimes are not guaranteed. |
| AI assistance | Existing GPT access | Use for design, code drafts, reviews and debugging; validate generated code locally. |
| Ads | AdMob later | Integrate only after gameplay; use test ad units during development. |
| Publishing | Google Play Console later | Do not register or pay until a tested release candidate exists. |

## 2. Engine choice and fallback

Godot is the first prototype choice because its official MIT license permits commercial use and does not impose an engine royalty. Redistribute the required Godot copyright / license text and preserve third-party notices. Unity Personal is also free for users who meet Unity’s eligibility rules; its current plan page describes a US$200,000 financial threshold for the relevant 12-month period. Eligibility and terms must be rechecked before use. No paid Unity plan is part of this plan.

The project will not install Godot and Unity plus multiple Android toolchains at once. First test Godot Mobile renderer. If a small scene cannot meet the visual / performance needs after optimization, compare a minimal Unity Personal prototype before committing.

## 3. Drive and local directory plan

| Location | Role | Rule |
| --- | --- | --- |
| Local active project directory | Active project source | Keep Git repository on a local volume with sufficient free space for imports and builds. |
| Separate local backup directory | Local snapshots and selected builds | Use dated compressed snapshots and preserve room for the next backup. |
| Official engine / SDK locations | Engine and Android toolchain | Install only required official components and maintain a suitable free-space buffer. |
| Google Drive / SAMURAI_OPEN_WORLD/ | Off-device backups and project documents | Upload milestone snapshots; do not work directly in a Drive-synced live project folder. |

## 4. Google Drive folder structure

```text
SAMURAI_OPEN_WORLD/
  00_MASTER_DOCUMENTATION/
  01_GAME_DESIGN/
  02_ARCHITECTURE/
  03_SOURCE_SNAPSHOTS/
  04_ASSET_REGISTRY/
  05_WORLD_REFERENCES/
  06_AUDIO_AND_UI/
  07_TEST_REPORTS/
  08_ANDROID_BUILDS/
  09_COLAB_NOTEBOOKS/
  10_RELEASE_AND_LEGAL/
```

## 5. Colab use cases

- Batch rename / validate assets and produce asset inventories.
- Generate procedural test data, map metadata or localization tables.
- Run small Python analysis jobs on exported performance logs or playtest surveys.
- Prototype non-real-time data processing or AI experiments where free compute is available.

Do not use Colab as the game editor, a permanent production server, a reliable build farm or a guaranteed GPU renderer. Free resources, GPU types, runtimes and idle limits are dynamic and can terminate. Save notebook outputs frequently and keep source notebooks in Drive / Git.

## 6. Version control and backup routine

| When | Action |
| --- | --- |
| Before first project change | Initialize Git; add .gitignore; commit clean project baseline. |
| After each feature | Review diff, run checks, commit with a clear message. |
| At end of work session | Push to a private remote if configured; otherwise create a dated local snapshot. |
| At milestone completion | Zip source excluding caches / builds, upload to Drive and verify the uploaded archive opens. |
| Weekly | Restore one backup into a temporary folder and confirm that the project opens. |
| Before engine / SDK update | Create a separate Git tag and complete Drive snapshot; update only one component at a time. |

## 7. Asset license registry

Every non-original asset must be recorded before it enters the release build. “Free download” does not mean commercial-use permission.

| Required field | Example / instruction |
| --- | --- |
| Asset ID / filename | ENV_TREE_001 / pine_tree.glb |
| Source URL and creator | Exact download page and creator name |
| License | CC0, CC-BY, MIT, custom license, etc.; never guess |
| Commercial use | Explicit yes / no / unclear; unclear means do not ship |
| Attribution | Exact required credit text and placement |
| Modification / redistribution | Record restrictions on editing or bundling source files |
| Date acquired / version | Date and asset version |
| Project use | Scene / world / build where used |

## 8. Asset safety rules

- Do not rip game assets, animations, music or maps from commercial games or YouTube videos.
- Do not assume images found in search results are usable in a commercial game.
- Prefer original assets or sources with clear commercial-use permissions and attribution requirements.
- Keep original license files and screenshots / receipts with the asset record.

## Official references

[S1] Godot Engine license - https://godotengine.org/license/

Godot is MIT-licensed; commercial use is allowed, with the required copyright and license notice.

[S2] Godot Android export guide - https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

Android export setup, including OpenJDK 17 and Android SDK requirements.

[S6] Godot license compliance - https://docs.godotengine.org/en/stable/about/complying_with_licenses.html

Include Godot and third-party license notices; asset licenses still need separate tracking.

[S7] Unity plans and eligibility - https://unity.com/products

Unity Personal eligibility and financial thresholds; verify eligibility before using Unity.

[S8] Google Colab FAQ - https://research.google.com/colaboratory/faq.html

Free compute availability and usage limits are dynamic and not guaranteed.

[S11] GitHub plans - https://docs.github.com/en/get-started/learning-about-github/githubs-plans

Free personal accounts include unlimited private repositories, subject to plan limits.
