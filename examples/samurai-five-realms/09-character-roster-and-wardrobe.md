# Character Roster, Appearance and Universal Wardrobe

> Status: approved design direction / not implemented. This document records the current character-design decisions from the project owner.

## 1. Core roster

The planned game roster contains **five playable characters, all female**. Their final names, biographies, individual facial designs, exact body proportions, voices and signature animations have not yet been specified. Do not invent those details and treat them as approved canon.

Each character must retain an individually authored identity:
- face shape, facial proportions and expressions;
- eyes, brows, nose, lips, skin/material response and facial animation;
- body proportions, posture and movement profile;
- natural hair colour, default hairstyle and identity-specific details;
- voice and personality, once separately defined.

Do not derive all five characters from one face preset with only hair-colour changes. Each must be recognisable independently.

## 2. Universal wardrobe rule — mandatory

**Any of the five characters can wear any outfit in the shared wardrobe.** Clothing ownership is not character-locked by default. The wardrobe is a shared catalogue; each character stores a separate equipped-outfit configuration.

For the initial five-character roster, the compatibility matrix is 5 × N, where N is the number of approved outfits. With the initial reference catalogue of 19 outfits, that is 95 character/outfit compatibility combinations to validate. This is a compatibility target, not a claim that all 95 fits are already built or tested.

Implementation requirements:
- Prefer a common humanoid skeleton and compatible clothing attachment conventions.
- Support per-character garment fitting, morph/corrective shapes or equivalent deformation where body proportions differ.
- Define body coverage, garment layers, attachment points and clipping exclusions.
- Allow separate hair, headwear, jewellery, footwear, garment and accessory slots.
- Preserve each character's face, body identity and hair identity when changing clothes.
- Support outfit save/load per character and a shared inventory catalogue.
- Any exceptions must be explicitly approved and documented; do not silently lock an outfit to one character.

## 3. Outfit references

The owner supplied 19 visual outfit references in the conversation. These are to be treated as **exact design references**: do not recolour, simplify, replace, or generate alternative designs when producing the corresponding production garments. 3D construction is necessary to make them wearable, but the 3D garment should faithfully preserve the supplied silhouette, colour arrangement, fabric layers, ornament placement and distinctive details.

Visible reference themes include:
- flowing fantasy gowns and long layered skirts;
- translucent sleeves, veils and trailing fabric;
- intricate metallic embroidery and ornamental structures;
- crystal, pearl, floral and gemstone details;
- feather-like shoulder / back structures;
- white, ice-blue, turquoise, pink, red, purple and other reference-specific palettes.

Do not assume every outfit is combat-ready. Combat suitability, locomotion clearance, collision, cloth simulation cost and clipping must be tested per garment. Preserve the visual design; solve functional fit through rigging, garment construction and simulation, not arbitrary redesign.

## 4. Appearance and hairstyle references

The owner supplied character appearance and hairstyle references covering:
- long black, midnight-blue, teal-highlighted, silver/blue and black/crimson hair;
- straight, layered, half-up, high ponytail and braided styles;
- face-framing locks, bangs, loose strands and ornate hair accessories;
- stylised anime/fantasy facial language, expressive large eyes, soft facial shapes and luminous skin presentation.

These are visual references, not final approved character identities. Build five distinct original identities. Do not copy a reference person's exact face or claim a reference image is a production character model.

## 5. Visual quality target

Use *Rise of the Ronin* only as a broad benchmark for grounded in-game rendering quality and believable materials; it is not a source for copying characters, costumes, assets, animations, UI or story. Character designs and outfits for this project remain original or faithfully derived from the owner's own approved design references.

Target quality:
- coherent anatomy and stable facial identity;
- high-quality skin, eye, hair and fabric materials;
- natural lighting and physically plausible response;
- detailed garment construction, embroidery, metal, leather, gems and transparent fabrics;
- consistent appearance across gameplay camera distances and lighting conditions.

## 6. Asset status and rights

Current supplied images are reference material only. No production-ready 3D character meshes, facial rigs, clothing meshes, textures, groom assets, animation clips or physics simulations are claimed to exist.

Before distributing reference images publicly or shipping derived assets, confirm the image and asset rights, creator permissions, licenses and attribution requirements. Keep unlicensed references in a private/local reference library and publish only material the project has permission to redistribute.

## 7. Acceptance gates

- [ ] Five distinct character identity sheets approved by owner.
- [ ] Shared humanoid skeleton / rig strategy documented and tested.
- [ ] Body measurement / proportion ranges defined for all five characters.
- [ ] Outfit catalogue and reference-to-production mapping complete.
- [ ] Every outfit has a fit-validation record for all five characters.
- [ ] Hair, accessory and garment attachment points documented.
- [ ] Per-character outfit persistence implemented and tested.
- [ ] Clipping, deformation and locomotion test suite passes.
- [ ] Public asset rights and provenance reviewed.

Until these gates pass, status remains **design direction / not implemented**.
