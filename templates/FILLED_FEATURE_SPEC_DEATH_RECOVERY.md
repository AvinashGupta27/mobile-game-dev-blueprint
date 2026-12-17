# Example feature specification — player death and recovery

**Status:** Implemented in prototype source and covered by the headless smoke test; interactive presentation still needs manual review.

## Goal

Prevent a defeated player from moving, attacking, interacting or taking repeated damage during the respawn delay. Restore the player to the current checkpoint with temporary damage protection.

## Non-goals

No death animation, ragdoll, checkpoint selection UI, save persistence or revive item.

## Files / systems

- prototype/scripts/player_controller.gd: dead state, input lock, damage rejection, invulnerability and respawn.
- prototype/scripts/main.gd: delayed respawn and current checkpoint ownership.
- prototype/tests/smoke_test.gd: deterministic state regression.

## Acceptance criteria

- [x] Lethal damage sets health to zero and enters dead state.
- [x] Dead physics clears velocity and ignores player actions.
- [x] Additional damage is rejected while dead.
- [x] Respawn restores health and control state.
- [x] Respawn grants a brief invulnerability window.
- [ ] Death/respawn presentation is reviewed interactively.
- [ ] Recovery is tested with keyboard and touch on a real phone.

## Validation

GitHub Actions headless smoke test verifies state and logic paths. It does not verify animation, audiovisual feedback or physical-device input feel.
