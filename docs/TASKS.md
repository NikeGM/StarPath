# Tasks

## Priority System

- P0: blocks project progress or prevents running/building the game.
- P1: needed for the next playable slice.
- P2: important soon, but not blocking the next playable slice.
- P3: backlog, polish, experiments, or later content.

## Current Priority Queue

### P1 BUG-001: Fix unreliable laser firing after target approach

- Suggested owner: Developer, then QA.
- Depends on: PLAY-002 implementation.
- Product outcome: Selecting a target reliably results in approach, in-range stop, and automatic laser firing.
- Acceptance criteria:
  - Selecting an asteroid, crystal, or monster consistently moves the ship close enough for the matching laser to fire.
  - The ship does not stop outside effective laser range during target approach.
  - Target switching and empty-space cancel still work during approach and attack.
  - QA can no longer reproduce `BUG-001` after repeated target selections.

### P1 PLAY-002: Three-laser auto-attack and raw resource drops

- Suggested owner: Architect first, then Developer.
- Depends on: PLAY-001 implementation and QA-001 passing without blockers.
- Product outcome: Each target family demonstrates the core three-lane mining identity.
- Acceptance criteria:
  - Asteroids are attacked by a green laser and drop Ferrite.
  - Crystals are attacked by a blue laser and drop Prismite.
  - Monsters are attacked by a red laser and drop Neurocores.
  - Auto-attack continues until the target is destroyed, the player switches targets, or the player taps empty space.
  - Resource counters are visible enough for prototype verification.

### P1 PLAY-003: First monster danger and defeat response

- Suggested owner: Architect first, then Developer.
- Depends on: PLAY-002.
- Product outcome: Monster sectors start to matter without making the first prototype punishing.
- Acceptance criteria:
  - A monster becomes aggressive when the ship enters monster attack range.
  - The aggressive monster orbits the ship and fires one simple projectile or damage pattern.
  - Ship HP and defense affect survivability.
  - A starting ship can defeat the weakest monster with roughly 25% HP loss as the tuning target.
  - At 0 HP, the ship teleports to the starting base and non-permanent map state resets.

### P1 MAP-001: Minimal three-sector first-ring map

- Suggested owner: Architect first, then Developer.
- Product outcome: The prototype communicates that asteroids, crystals, and monsters live in separate spatial lanes.
- Acceptance criteria:
  - The map has a center base, a safe empty inner circle, and one playable ring.
  - The playable ring is split into asteroid, crystal, and monster sectors.
  - The first ring has no bosses.
  - Sector boundaries and target placement are readable on a mobile-shaped viewport.

### P1 ECON-001: First raw resource upgrade loop

- Suggested owner: Concept for unresolved tuning decisions, then Architect and Developer.
- Depends on: PLAY-002.
- Product outcome: Raw resource gain turns into visible short-session progression before credits, selling, or prestige are introduced.
- Acceptance criteria:
  - Ferrite, Prismite, and Neurocores can each be spent on one clear laser upgrade lane.
  - Strength, speed, and productivity exist as readable numeric upgrade concepts.
  - Upgrade purchases visibly change farming performance.
  - Placeholder values are acceptable until Concept locks final formulas.

### P1 DESIGN-001: Lock minimum prototype upgrade rules

- Suggested owner: Concept.
- Product outcome: Product and Architect can stop treating the first economy as placeholder-only.
- Acceptance criteria:
  - Decide which first actions raise player level.
  - Decide the first upgrade formulas or approve provisional tuning ranges.
  - Decide whether monsters are an equal farming lane from the start or a danger system that gradually becomes farmable.
  - Decide initial ship attack range and early monster weapon range targets.

### P2 ECON-002: Credits, selling, level discounts, and restart currency

- Suggested owner: Product after DESIGN-001, then Architect.
- Product outcome: The first playable loop becomes a round-based progression loop.
- Acceptance criteria:
  - Define how resources sell into credits.
  - Define current-round shop upgrade categories.
  - Define how player level reduces laser upgrade costs.
  - Define how total round earnings convert into restart currency.

### P2 MAP-002: Outer-ring boss gate rules

- Suggested owner: Concept for any missing boss fantasy, then Product and Architect.
- Product outcome: The map has a progression gate beyond the first playable ring.
- Acceptance criteria:
  - Define when outer rings unlock.
  - Define three bosses per later ring, one per sector.
  - Define what resets on defeat versus restart.

### P2 SAVE-001: Save/load foundation

- Suggested owner: Architect first, then Developer.
- Product outcome: Progression work can persist once the economy loop exists.
- Acceptance criteria:
  - Save current resources, player level, upgrades, and relevant run state.
  - Load saved state without breaking a fresh install or empty save.
  - Include basic GdUnit4 coverage for save/load behavior.

### P2 TEST-001: Economy and progression test coverage

- Suggested owner: QA and Developer.
- Depends on: ECON-001 or ECON-002.
- Product outcome: Core progression math can change without silent regressions.
- Acceptance criteria:
  - Cover resource gain and spending.
  - Cover upgrade cost changes.
  - Cover restart and permanent state once restart exists.

### P3 ASSET-001: Asset pipeline and manifest

- Suggested owner: Content and Infra.
- Product outcome: Future art work is traceable and replaceable.
- Acceptance criteria:
  - Create `docs/ASSET_MANIFEST.md`.
  - Track source, license, purpose, and replacement status for prototype assets.

### P3 EXPORT-001: Android export preset

- Suggested owner: Infra.
- Product outcome: Mobile packaging starts after the prototype is worth testing.
- Acceptance criteria:
  - Add an Android export preset when the prototype is playable.
  - Document any local SDK requirements separately from generated build output.

## Backlog

- Add first asteroid, crystal, monster, resource, laser, zone, and boss data once prototype systems exist.
- Keep attack resolution extensible for future area attack and multi-target upgrades.
- Define first permanent restart-shop upgrades.
- Add boss resurrection behavior when bosses exist.
- Add light 2.5D visual polish experiments after the 2D prototype is stable.
- Add additional resource nodes, monster variants, and sector content after the first playable ring proves fun.

## In Progress

- None.

## Done

- Initial project/tooling setup.
- GdUnit4 installation.
- Role prompt setup.
- P1 PLAY-001: Runnable tap movement and targeting prototype.
  - Architect prepared the implementation prompt/spec.
  - Developer added a runnable Godot main scene with placeholder 2D ship and asteroid/crystal/monster targets.
  - Implemented tap/click movement, target selection, target switching, and empty-space cancel at prototype level.
  - `project.godot` now launches `res://scenes/main/main.tscn`.
  - `gdformat`, `gdlint`, and a Godot headless smoke check passed according to `docs/HANDOFF.md`.
- P1 QA-001: First playable control-loop smoke pass.
  - Manual QA verified tap-to-move, target select, target switch, empty-space cancel, and main scene launch.
  - No blocking findings were reported.
