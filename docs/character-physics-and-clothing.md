# Character, Hair, Cloth and Accessory Physics Requirements

> Status: target requirements, not implemented or performance-verified. These requirements must be treated as a cross-system design constraint, not a late visual polish task.

## 1. Goal

The game owner expects convincing physical motion across character hair, clothing, accessories and character movement, including airborne movement. The target is high visual quality while remaining viable on Android hardware. “Excellent physics” is a quality goal; it is not a promise of full-resolution simulation for every strand and garment on every device.

## 2. Hair dynamics

Required behaviour:
- Hair follows head and body motion with inertia and secondary motion.
- Long hair and loose strands react to wind, acceleration, turning, jumping, falling and landing.
- Hair must collide or be constrained against the head, shoulders, torso and relevant clothing where feasible.
- Braids, ponytails, ribbons and attached ornaments need distinct response profiles.
- Hair must avoid obvious clipping, jitter, explosive motion and frame-rate-dependent behaviour.
- Character identity hairstyles must remain recognisable when accessories or outfits change.

Mobile implementation strategy:
- Evaluate a hybrid approach: authored skeletal hair guides / bones for major locks, with limited secondary simulation for selected strands.
- Use simplified collision proxies and distance-based simulation tiers.
- Reduce active simulation for distant characters and off-screen characters.
- Use deterministic or stable fixed-step behaviour where needed; test low-frame-rate recovery.
- Do not assume per-strand high-fidelity simulation is affordable on target phones.

## 3. Cloth and garment dynamics

Required behaviour:
- Garments respond plausibly to gravity, movement, acceleration, turning, jumping, falling and wind.
- Sleeves, skirts, veils, capes, ribbons and trailing panels may have different simulation settings.
- Layered and translucent fabrics must preserve their visual order and avoid severe self-intersection.
- Cloth must collide with the character body and other garment layers where required.
- Jewellery, chains, tassels, feathers and rigid ornaments must not behave like soft fabric.
- Clothing must preserve its approved silhouette, palette, embroidery and ornament placement.

Implementation strategy:
- Use authored garment meshes, skinning and simulation selectively rather than simulating every fabric surface at maximum detail.
- Create low-cost collision proxies and garment-specific simulation profiles.
- Separate rigid accessories from deformable cloth.
- Use distance-based and platform-tier simulation quality.
- Provide stable fallback behaviour when simulation budget is exceeded.

## 4. Character movement and airborne response

Hair and cloth systems must integrate with the animation / movement state machine, including:
- idle, walk, run and sprint;
- starts, stops, sharp turns and direction changes;
- jump anticipation, take-off, airborne movement and landing;
- falls, knockback, dodge and combat transitions;
- swimming or water interaction only if that traversal mode is later approved.

Airborne cloth must respond to character velocity, gravity and wind. Motion should not look detached from the character or continue indefinitely after landing.

## 5. Wind and environment coupling

Provide a shared wind field or equivalent environmental force input so foliage, hair and cloth can respond coherently. Wind can vary by region, weather and local shelter. Keep the wind model cheap and stable; avoid per-object high-cost force calculations when a shared field or sampled parameters will work.

## 6. Performance and quality tiers

Define explicit device tiers after profiling. Potential controls include:
- number of simulated hair guides / bones;
- cloth simulation resolution and active garment panels;
- collision proxy count;
- simulation update frequency;
- distance at which simulation is simplified or disabled;
- quality of transparent materials and overdraw.

Do not set final numeric budgets before testing on representative Android devices. Capture frame pacing, CPU/GPU time, memory, battery and thermal behaviour. A quality setting is acceptable only if the game remains stable and responsive.

## 7. Required validation

- [ ] Stand, walk, run, stop and turn tests for every hair profile.
- [ ] Jump, airborne turn, fall and landing tests.
- [ ] Garment/body collision and inter-layer clipping tests.
- [ ] Wind direction / strength transition tests.
- [ ] Accessory stability tests for chains, tassels, feathers and jewellery.
- [ ] Low-frame-rate and pause/resume stability tests.
- [ ] Character swap and outfit swap state reset tests.
- [ ] Tests across all five characters and every approved outfit.
- [ ] Real Android device profiling at target quality tiers.

## 8. Current implementation status

No production hair simulation, cloth solver, accessory physics, wind field, animation-driven simulation integration or Android performance evidence is currently recorded in the repository. The Godot starter prototype remains a simple proof-of-fit and must not be represented as having these systems.
