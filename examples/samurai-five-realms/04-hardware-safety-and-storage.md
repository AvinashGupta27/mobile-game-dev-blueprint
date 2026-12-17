# SAMURAI: FIVE REALMS (working title)

Laptop Safety & Resource Policy

> DOCUMENT 04  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Example device baseline (replace with your own verified specifications)

| Resource | Observed / stated | Safe project policy |
| --- | --- | --- |
| CPU | laptop-class mobile CPU (exact model intentionally omitted) | Keep one major heavy application active at a time. |
| GPU | mid-range mobile GPU plus integrated graphics (exact models intentionally omitted) | Use low editor preview settings; avoid ray tracing and heavy real-time effects. |
| RAM | 16 GB RAM baseline (adapt to your machine) | Close browser tabs and unused apps before imports / builds. |
| System volume | Measure available space before installs | Install required editor / SDK components only if a suitable free-space buffer remains. |
| Active project volume | Measure available space before imports and builds | Keep project footprint controlled and preserve free space for imports and builds. |
| Backup volume | Measure available space before snapshots | Use for selected exports and dated backups; avoid duplicate asset libraries. |
| Total shown free | Not included in this public edition | Partitions are separate volumes. One drive cannot automatically use another drive’s free space. |

## 2. Laptop-first operating rules

- Use the laptop on a hard, flat, ventilated surface. Keep intake and exhaust vents unobstructed.
- Use the manufacturer-approved compatible charger; do not use an unverified high-wattage adapter.
- Do not overclock, undervolt, disable thermal protections, modify BIOS settings or force maximum fan / power modes for this project.
- Use editor preview at 1280 x 720 and a 30 FPS cap where the engine / editor permits it.
- Use baked lighting, simple shadows and low / medium preview quality. High-quality screenshots are not a reason to run continuous heavy rendering.
- Do not run Blender renders, asset conversions and the game editor at the same time.
- Avoid synthetic stress tests such as long GPU burn-in tests. Measure ordinary project workloads instead.
- Keep Windows Security and normal system protections enabled; install drivers and tools only from official sources.

## 3. Stop-work conditions

Stop the workload and let the laptop cool if it repeatedly freezes, shuts down, throttles severely, produces an unusual grinding fan noise, or shows an overheating warning. Stop using and disconnect power if safe if there is a burning smell, battery swelling or unusual electrical sound. Seek qualified service rather than opening or modifying the laptop if there is a suspected hardware fault.

## 4. Workload policy

| Task | Allowed approach | Avoid |
| --- | --- | --- |
| Godot editor | One small project, low preview quality | Opening multiple heavy test projects at once |
| Blender | Simple modelling / inspection; close editor first for heavy tasks | Cycles high-sample renders while game editor is open |
| Colab | Use cloud runtime for suitable Python / batch jobs | Assuming the free GPU is guaranteed or continuously available |
| Android builds | Build when needed; clear only known generated caches | Repeated full clean builds after every tiny change |
| Browser / GPT | Keep only required tabs open during imports / builds | Large tab count while memory-intensive tasks run |

## 5. Storage and recovery thresholds

- System volume: maintain a healthy free-space buffer after all required tools are installed; pause new installs if that buffer is exhausted.
- Active project volume: keep the early prototype footprint modest and leave room for imports, exports, and temporary files.
- Backup volume: keep enough free space for the next dated snapshot; move older archives to separate storage when appropriate.
- These are conservative project-management practices, not manufacturer limits. Set numeric thresholds from your own drive capacity and toolchain; re-check free space before downloads.

## 6. No-upgrade commitment

> Constraint
> This plan assumes no RAM, SSD, operating-system or laptop replacement. If a milestone cannot run safely on the current hardware, reduce scene complexity or move suitable batch processing to cloud tools; do not pressure the user to upgrade.
