# Example bug report — leaving the prototype ground plane

**Example based on the 17 December 2026 source audit.**

- Severity: Major prototype defect
- Area: World bounds / player recovery
- Original behaviour: The ground plane was finite, but no out-of-bounds recovery existed. A player could move beyond the ground and continue falling.
- Expected: Return to a known-safe checkpoint without leaving the player stuck below the level.
- Root cause: The prototype did not monitor player position against a fall height or safe horizontal bounds.
- Fix: GameRoot checks player position and calls PlayerController.respawn(checkpoint_position) when the player leaves the safe area. Completing the shrine objective updates the checkpoint.
- Automated check: The Godot smoke test moves the player outside the horizontal bound, calls the GameRoot process check, and verifies recovery to the latest checkpoint.
- Not yet verified: Walking off each edge, jumping outside the arena and real-device respawn feel remain manual tests.
