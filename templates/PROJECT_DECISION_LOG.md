# Project Decision Log

Record decisions that affect engine, architecture, scope, monetization, storage, security or publishing.

| ID | Date | Decision | Options considered | Reason | Revisit trigger |
|---|---|---|---|---|---|
| ADR-0001 | 16 Dec 2026 | Use Godot 4.x Mobile renderer for first proof-of-fit | Godot / Unity Personal / Unreal | Strict zero-engine-cost objective and mobile-first scope; test before locking in | If Android test scene or performance requirements fail |
| ADR-0002 | 16 Dec 2026 | Offline-first single-player | Always-online / offline-first / multiplayer | Solo scope and no shared-world gameplay | If a validated online feature requires a change |
