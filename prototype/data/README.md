# Prototype content data

The prototype consumes two small JSON definitions at runtime:

- `enemies/cedar_guard.json` configures the starter guard's health, patrol, vision, chase and attack timing.
- `missions/cedar_shrine_clue.json` configures the shrine objective position, interaction range, checkpoint offset and completion message.

The sample item and dialogue files are illustrative only. The current prototype does not include an inventory or dialogue runtime.

## Rules

- Keep identifiers stable after data is referenced by a save file.
- Increment `schema_version` when a data format changes incompatibly.
- Keep tuning values in JSON when they are content configuration; keep code-level invariants in scripts.
- Validate new JSON with `python scripts/validate_content_data.py` and the Godot smoke test.
- Do not put API keys, user data, secrets, or production credentials in game content files.
- Do not add asset paths until the referenced assets have a verified license record.
