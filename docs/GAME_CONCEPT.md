# Game Concept

This is the living concept document for StarPath. The Concept / Game Design chat owns this file and should keep it current when the fantasy, loop, progression, or design direction changes.

## High-Level Pitch

StarPath is a simple, polished mobile mining/idle game inspired by the round-based farming and reset flow of Idle Pocket Crafter: Mine Rush, with a cleaner space-mining visual direction closer to Idle Planet Miner.

The player controls a small spaceship that farms asteroids, crystals, and monsters. Each target type is handled by its own colored laser, creating three linked progression lanes inside one readable mobile screen.

## Design Pillars

- Simple first interaction: the player should understand the main action within seconds.
- Satisfying incremental progress: every short session should produce visible growth.
- Three-lane mining identity: asteroids, crystals, and monsters should each feel distinct without becoming three separate games.
- Space-mining fantasy: ship lasers, resources, upgrades, map zones, and bosses should feel like a cohesive journey.
- Mobile-friendly pacing: playable in short sessions, with minimal input friction.
- Small-scope polish: prefer fewer systems that feel good over many shallow systems.

## Locked Core Fantasy

- The player controls a spaceship.
- The ship farms three target families: asteroids, crystals, and monsters.
- The ship has one laser for each target family:
  - Green laser: asteroid lane.
  - Blue laser: crystal lane.
  - Red laser: monster lane.
- Each target family drops its own resources.
- Resources can be spent on laser upgrades or sold for credits.
- The art direction should lean toward readable, polished space-mining visuals rather than a noisy arcade look.

## Locked Control And Combat Model

- The player taps a point on the map and the ship flies there.
- The player taps a resource or monster target and the ship flies into attack range.
- Once in attack range, the ship automatically attacks the selected target.
- The ship keeps attacking until the target is destroyed, the player selects a different target, or the player taps empty space.
- Tapping a different object switches the current target.
- Tapping empty space cancels the current attack and moves the ship to the tapped point.
- This creates a light active-control layer while preserving idle-style automatic farming.

## Target Behavior

- Asteroids are fixed in place and do not move.
- Crystals are fixed in place and do not move.
- Monsters become aggressive when the ship enters their attack range.
- Early monsters should have a shorter attack range than the player ship, with exact values tuned later.
- Aggressive monsters orbit around the player ship and fire at it.
- Monster combat should start simple: one orbit behavior and one shooting pattern are enough for the first prototype.

## Ship Survivability

- The ship has HP.
- The ship has defense.
- HP and defense have their own upgrade path separate from laser upgrades.
- Ship survivability should matter mainly in monster sectors and boss encounters.
- When the ship reaches 0 HP, the player is teleported back to the starting base.
- Defeat resets the full non-permanent map state and resurrects all bosses.
- Defeat is not a prestige restart; the player keeps round progression unless a later rule explicitly adds an extra penalty.
- The weakest monsters should be killable immediately by a starting ship, with a rough initial target of about 25% HP lost during the fight.

## Future Attack Extensions

These should be considered when designing the targeting/combat architecture, but they are not required in the first playable prototype.

- Area attack: the selected target is hit, and nearby objects are also affected.
- Multi-target attack: the player can select a second target if it is within attack range.
- Combat and targeting code should avoid assuming that one laser can only ever affect one object.

## Core Loop

1. The player taps a destination or target.
2. The ship moves into position.
3. If a target is selected, the matching laser automatically attacks it.
4. Asteroids, crystals, and monsters drop resources.
5. The player upgrades laser strength, speed, and productivity for each lane.
6. The player can sell resources for credits.
7. Credits buy current-round shop upgrades.
8. Upgrades raise the player level.
9. Player level reduces laser upgrade costs.
10. The player pushes outward into stronger zones with better loot.
11. Crossing key boundaries triggers a boss-monster challenge.
12. The player eventually restarts the round for permanent currency.

## Progression Layers

### Laser Upgrades

Each laser lane can improve through:

- Strength: increases damage or extraction power per hit.
- Speed: improves attack/mining frequency.
- Productivity: increases resource output or yield multiplier.

The first prototype should keep these as clear numeric upgrades before adding special effects.

### Ship Upgrades

The ship has a separate survival upgrade path:

- HP: increases how much damage the ship can take.
- Defense: reduces incoming damage or improves effective survivability.

The first prototype should include the stats in the model even if the initial balance is forgiving.

### Resources And Credits

- Asteroids, crystals, and monsters produce their own resources.
- Working first resource names:
  - Ferrite: drops from asteroids and upgrades laser damage.
  - Prismite: drops from crystals and upgrades laser productivity.
  - Neurocores: drop from monsters and upgrade laser attack speed.
- Resources are used for laser progression.
- Resources can also be sold for credits.
- Credits are spent in the current-round shop.
- Current-round shop upgrades reset on restart.

### Player Level

- Player level increases through progression during the round, likely from buying upgrades.
- Player level reduces the cost of laser upgrades.
- Player level persists through restart.
- This gives the player a permanent sense of forward motion even when the run resets.

### Restart / Prestige

- The player can restart the run.
- Restart grants a special permanent currency.
- Special currency amount is based on total earnings during the current round.
- Player level is preserved.
- Everything else resets unless later marked as permanent.
- Permanent currency is spent in a separate shop for lasting upgrades.

## Map Structure

- The map is made of concentric circles divided evenly into three sectors.
- The center contains the starting base.
- The inner circle around the base is a safe empty zone.
- Each sector corresponds to one target/resource lane: asteroids, crystals, or monsters.
- Each sector contains zones.
- Zones farther from the center have better loot and stronger threats.
- The first playable ring has no bosses.
- Every ring after the first has three bosses: one boss in each sector.
- Bosses gate outward progression through their sector/ring.
- The map should communicate progression spatially without requiring complex navigation in the first prototype.

## Current Direction

- The first prototype uses a 2D top-down presentation.
- Light 2.5D polish can be considered later as a visual layer, but gameplay, targeting, ranges, and map logic should stay 2D.
- Android first, then iOS unless this changes.
- GDScript is the default implementation language.
- The first prototype should prove the three-laser farming loop before expanding map content.
- Keep the first map implementation minimal: one circular map, three sectors, and a small number of zones.

## Open Design Questions

- Which actions increase player level: laser upgrades, credits earned, targets destroyed, or total round earnings?
- What are the first current-round shop upgrades?
- What permanent upgrades should exist in the restart shop without breaking early balance?
- Should monsters be an equal farming lane from the start, or a danger system that gradually becomes farmable?
- What are the exact initial attack ranges for ship lasers and monster weapons?

## Implementation-Ready Notes

- Build the first playable skeleton around one circular map with three sectors, one zone per sector, one target type per sector, and one visible progression goal.
- Use 2D top-down presentation for the first prototype.
- Implement the three laser lanes early, but start with simple numbers: strength, speed, productivity.
- Implement click-to-move and click-target-to-auto-attack as the first interaction model.
- Implement empty-space clicks as attack cancel plus movement.
- Implement object clicks as target switching.
- Keep asteroids and crystals stationary.
- Implement monsters with one simple orbit-and-shoot behavior.
- Start with monster attack range lower than ship attack range; tune exact values in prototype.
- Add ship HP and defense as separate stats, even if survival balance is gentle at first.
- Implement 0 HP as teleport back to the starting base, full non-permanent map reset, and boss resurrection.
- Use Ferrite, Prismite, and Neurocores as the first resource names unless visual direction later suggests stronger alternatives.
- Build the map as concentric rings split into three sectors: base at center, safe empty inner circle, no bosses in the first playable ring, and three bosses per later ring.
- Design attack resolution so future area and multi-target attacks can be added without rewriting the core targeting model.
- Add credits and resource selling only after raw resource gain and upgrades feel readable.
- Add restart currency after total round earnings are tracked.
- Avoid committing to complex economy balance until the interaction feels good.
- Avoid art-heavy boss variety in the first pass; one boss behavior with different stats is enough.
