# SAMURAI: FIVE REALMS 

Game Design Document

> DOCUMENT 01  \|  VERSION 1.0  \|  16 December 2026
> Status: planning baseline. No engine, project, SDK or paid service has been installed or purchased by preparing these documents.

> **Publication status:** Planning baseline. No playable build or implementation validation is included.

## 1. Product vision

A mobile-first open-world fantasy action-adventure set across a mythic archipelago of distinct realms. The planned playable roster contains **five female characters**, each with her own permanent face, body identity, hairstyle and personality. Players are rewarded for curiosity: noticing environmental clues, finding hidden paths, helping strangers, uncovering old stories and choosing when to fight, sneak or simply explore. The first release is proven through one compact but complete open-world region before expansion.

## 2. Genre and player promise

| Element | Design direction |
| --- | --- |
| Genre | Third-person mobile open-world action-adventure; exploration; traversal; optional stealth; melee combat; character and wardrobe customisation. |
| Player fantasy | Explore a mythic world as one of five distinct female characters; each character keeps her identity while sharing the same wardrobe. |
| Core promise | A beautiful world worth exploring, meaningful discoveries, responsive combat and fair progression. |
| Session style | Short mobile sessions are supported, but the world also rewards longer exploration sessions. |
| Business model | Free-to-play with optional cosmetics, expansions and rewarded ads; no pay-to-win. |

## 3. Core gameplay loop

1. Enter a region and notice landmarks, weather, sounds, tracks or unusual activity.
2. Choose a destination, follow a rumour or investigate an environmental clue.
3. Approach the encounter: negotiate, sneak, distract, evade or fight where appropriate.
4. Complete the objective, discover an optional secret or recover an item/story fragment.
5. Earn non-paywalled progression rewards and unlock new routes, skills or cosmetic choices.
6. Return to free exploration; the game should not force a mission immediately.

## 4. MVP region: The Cedar Valley

A compact Japanese-inspired region for the first playable slice. Initial block-out target: roughly 200 m x 200 m of traversable space, adjusted to the actual phone and editor performance. This is a prototype scale, not the final world size.

| Landmark | Purpose |
| --- | --- |
| Forest path | Teach movement, camera control and environmental navigation. |
| Small shrine | Introduce a quiet discovery / lore interaction. |
| Abandoned camp | Teach stealth, enemy awareness and optional combat. |
| River crossing | Create a memorable vista and a navigation choice. |
| Hidden entrance | Reward observation and provide one optional secret. |
| Lookout ridge | Show the region’s geography and guide the player visually. |

## 5. Long-term realm plan

| Realm | Visual identity | Gameplay identity | Release status |
| --- | --- | --- | --- |
| Japan / Cedar Valley | Misty cedar forest, shrines, villages, cliffs | Stealth routes, folklore clues, sword encounters | MVP region |
| Wild Forest | Dense canopy, wetlands, ancient trees | Tracking, wildlife avoidance, hidden paths | Future expansion |
| Desert Empire | Wind-carved rock, ruins, heat haze | Water routes, buried ruins, visibility challenges | Future expansion |
| Snow Kingdom | Snowfields, frozen passes, pine forests | Cold exposure as a light optional system, tracking in snow | Future expansion |
| Island Chain | Coasts, reefs, cliffs, jungle interiors | Boats / traversal, storms, coastal mysteries | Future expansion |

## 6. Five-character roster and universal wardrobe

- The planned core roster is five female playable characters. Their names, biographies and final individual designs remain owner-defined and must not be invented by implementation agents.
- Each character has a distinct, persistent face, facial proportions, body proportions, hair identity, expressions and personality.
- **Any character can wear any outfit.** The wardrobe is shared; clothing is not character-locked by default.
- Every outfit must be fitted and validated against all five character bodies. Preserve the approved reference silhouette, palette, layers, embroidery, ornaments and accessories when building 3D garments.
- Hair, clothing, jewellery, headwear and accessories must support the character animation and physics pipeline. Outfit changes must not alter a character's face or identity.
- Character appearance references and supplied garment references are design inputs only. Production meshes, materials, rigs and animations must be built and licensed/cleared separately.
- See [Character Roster and Universal Wardrobe](09-character-roster-and-wardrobe.md) and [Character, Hair, Cloth and Accessory Physics Requirements](../../docs/character-physics-and-clothing.md).

| Control | Mobile interaction |
| --- | --- |
| Movement | Left virtual stick; walk / run with pressure or a sprint toggle. |
| Camera | Right-side drag; sensitivity and inversion settings. |
| Attack | Contextual light attack; later heavy attack / combo. |
| Defence | Dodge and block; parry only after core combat feels reliable. |
| Stealth | Crouch / concealment interaction; avoid over-complicated stealth simulation in MVP. |
| Interact | Single context button for doors, clues, items and conversations. |
| Accessibility | Adjustable sensitivity, UI scale, subtitles, vibration and graphics presets. |

## 7. MVP feature boundaries

| Included in first slice | Explicitly deferred |
| --- | --- |
| One temporary production-validation character, third-person camera, touch controls | Five-character production roster is a later gated milestone; co-op and PvP remain deferred |
| One small region, one short mission, one optional secret | Five complete worlds, seamless globe, vehicles / boats |
| One enemy archetype, basic patrol and detection | Large enemy factions, advanced squad tactics, boss roster |
| Basic sword attack, dodge and hit feedback | Deep combo tree, weapon crafting, complex dismemberment |
| Local save and settings | Cloud save, accounts, live events, guilds |
| Android test build | iOS release and broad device certification |

## 8. Quality principles

- Clarity before spectacle: controls, enemy telegraphs and objectives must be readable on a phone screen.
- Exploration is optional but worthwhile; avoid map icons that reveal every secret.
- Combat must feel responsive at the chosen device frame-rate target.
- Monetization must not sell combat power or remove essential story content from free players.
- Do not copy protected characters, maps, music, animations, UI or story from other games. Use references only to study broad design qualities.

## 9. Visual, character and audio direction

- Target detailed, high-quality in-game character rendering with coherent anatomy, recognisable faces, expressive eyes, carefully authored hair, rich garment materials and believable lighting. Final stylisation must follow owner-approved character look development; do not treat a single game reference as a character-design source.
- Preserve the exact supplied outfit designs during production garment construction. Do not generate substitute designs, recolour them, or simplify their identifying details.
- Hair, cloth, jewellery and accessories should react convincingly to movement, gravity, wind and airborne motion. See the dedicated physics requirements and mobile simulation tiers.
- Use baked lighting for static spaces, a small number of dynamic lights, selective fog / particles, controlled foliage density and clear silhouettes.
- Give each realm a distinct visual identity so players can recognise it from landmarks, vegetation, architecture, weather and colour palette.
- Build ambience from original or correctly licensed layers: wind, leaves, distant wildlife, water, footsteps and restrained musical cues.

## 10. Progression and rewards

- Reward exploration with lore, shortcuts, cosmetic unlocks, crafting materials or skill choices; keep important discoveries meaningful without forcing repetitive grinding.
- Keep combat power and essential story progression earnable through normal play. Purchases must not be required to finish the main journey.
