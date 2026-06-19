# Handoff

## Current State

- Initial Godot project exists.
- GdUnit4 is installed as `addons/gdUnit4`.
- Tooling is installed/configured for CodeGraph, Context7, agentmemory, gdtoolkit, Semgrep, and promptfoo.
- PLAY-001 gameplay scenes and scripts now exist for a small runnable 2D tap-movement and targeting prototype.
- Product considers PLAY-001 implementation-complete and QA-001 manually passed with no reported blockers.
- `project.godot` now launches `res://scenes/main/main.tscn` as the main scene.
- The prototype has one player ship placeholder and selectable asteroid, crystal, and monster placeholders.
- PLAY-002 prototype combat is implemented: selected targets are auto-attacked in range, laser color matches target family, destroyed targets drop raw resources, and resource counters are visible.
- BUG-001 is open: during PLAY-002 manual testing, the ship sometimes stops outside effective laser range and the laser does not fire.
- Upgrades, selling, credits, player level, save/load, map sectors, monster aggression, ship HP/defense, defeat reset, bosses, and prestige are still intentionally not implemented.
- Product backlog is now split into buildable P1 tasks with product-level acceptance criteria in `docs/TASKS.md`.

## Last Changed

- Added project coordination docs and reusable role prompts.
- Added a Concept / Game Design prompt and `docs/GAME_CONCEPT.md` as the concept source of truth.
- Added a Product / Backlog / Triage prompt and `docs/BUGS.md` for prioritized tasks and bug tracking.
- Refined role boundaries: Product owns concept -> prioritized tasks; Architect owns selected task -> Developer prompt/spec.
- Refined QA prompt: QA must answer in Russian and include a clear copyable Developer handoff block when fixes are needed.
- Refined Infra prompt: Infra owns requested Git operations and CodeGraph sync/status after project changes.
- Expanded `.gitignore` for local IDE, OS, temp, log, and export artifacts.
- Concept chat locked the main game direction: spaceship farming asteroids, crystals, and monsters through three colored laser lanes, with resource selling, round upgrades, level-based discounts, prestige restart currency, and a circular three-sector map.
- Concept chat locked the control/combat model: tap-to-move, tap-target-to-enter-range, automatic attacks until target change/destruction, stationary asteroids/crystals, orbiting shooting monsters, and ship HP/defense upgrades.
- Concept chat locked targeting and defeat rules: tapping a new object switches target, tapping empty space cancels attack and moves, 0 HP teleports the ship to the starting base, and early monsters have shorter range than the player ship.
- Concept chat locked the map and first resource structure: concentric rings split into three sectors, base at center, safe empty inner circle, no bosses in the first ring, three bosses per later ring, Ferrite from asteroids for damage, Prismite from crystals for productivity, and Neurocores from monsters for attack speed.
- Concept chat locked 2D top-down presentation for the first prototype; light 2.5D is only a possible later visual polish layer.
- Product triage split the first playable slice into smaller tasks: PLAY-001 movement/targeting, PLAY-002 three-laser auto-attack, PLAY-003 monster danger/defeat, MAP-001 first-ring map, ECON-001 raw resource upgrades, DESIGN-001 upgrade/range rules, and QA-001 smoke pass.
- Architect prepared a Developer-ready implementation prompt/spec for P1 PLAY-001: Runnable tap movement and targeting prototype.
- Developer implemented PLAY-001:
  - Added `scenes/main/main.tscn` and `scripts/main/main.gd` for input, target selection, target switching, empty-space cancel, and status text.
  - Added `scenes/player/player_ship.tscn` and `scripts/player/player_ship.gd` for `CharacterBody2D` movement to tapped points or into target attack range.
  - Added `scenes/targets/prototype_target.tscn` and `scripts/targets/prototype_target.gd` for selectable asteroid/crystal/monster placeholders with generous tap radii and selected visuals.
  - Added only the minimal `run/main_scene` setting to `project.godot`.
- Product triage marked PLAY-001 done in `docs/TASKS.md`, promoted QA-001 as the current top priority, and kept PLAY-002 as the next implementation task after QA.
- Manual QA completed QA-001 successfully: scene launch, movement, target select, target switch, and empty-space cancel were reported OK.
- Product triage marked QA-001 done in `docs/TASKS.md` and promoted PLAY-002 as the current top implementation priority.
- Developer implemented PLAY-002:
  - Added target health, destroyed state, drop amounts, resource-name mapping, laser colors, and health bars to `scripts/targets/prototype_target.gd`.
  - Added in-range auto-attack, attack timing, laser drawing, and `attack_landed` / `target_destroyed` signals to `scripts/player/player_ship.gd`.
  - Added Ferrite, Prismite, and Neurocores counters plus destruction/drop status handling to `scripts/main/main.gd`.
  - Added `UI/ResourceLabel` and prototype target health/drop tuning to `scenes/main/main.tscn`.
- Product triage registered `BUG-001: Ship can stop outside laser range and fail to fire` as an S1 blocker for reliable PLAY-002 verification.
- Infra reviewed `.gitignore` against Godot VCS guidance and added `*.translation` to keep generated translation remaps out of Git.

## Decisions

- Use Godot 4 and GDScript by default.
- Use repo files as the source of truth between chats.
- Use short-lived role/task chats instead of one permanent all-purpose chat.
- Use `docs/GAME_CONCEPT.md` for living game-concept decisions and open design questions.
- Use `docs/TASKS.md` and `docs/BUGS.md` as the source of truth for priorities, implementation queue, bugs, regressions, and polish issues.
- Use Architect / Implementation Planner for detailed implementation specs and Developer prompts, not for product-roadmap ownership.
- Add a QA/reviewer role separate from feature implementation.

## Next Task

- Fix `BUG-001: Ship can stop outside laser range and fail to fire`.
- After the fix, QA should rerun the PLAY-002 smoke pass for green/blue/red auto-attacks, resource drops, target switching during attack, empty-space cancel during approach/attack, and destroyed-target non-selection.

## Top Priorities

- Bug / Implementation: P1 BUG-001, because unreliable laser firing blocks PLAY-002 verification.
- QA: verify BUG-001 is no longer reproducible, then finish the PLAY-002 manual smoke pass.
- Implementation: P1 PLAY-003 only after PLAY-002 QA passes without blockers.
- Design: P1 DESIGN-001 to lock minimum prototype upgrade rules before ECON-001 becomes non-placeholder.

## Risks

- Godot headless runs from inside Codex may fail if Godot tries to write logs/user data to `~/Library/Application Support/Godot`; use a project-local `--log-file` when needed.
- Godot scene/resource files can be awkward to merge, so avoid parallel edits to the same `.tscn` or `.tres` files.

## Commands Run

- `codegraph status /Users/nike/Documents/StarPath`
- `sed -n '1,260p' docs/START_HERE.md`
- `sed -n '1,260p' docs/HANDOFF.md`
- `sed -n '1,320p' docs/GAME_CONCEPT.md`
- `sed -n '1,360p' docs/TASKS.md`
- `sed -n '1,320p' docs/BUGS.md`
- `git status --short --branch`
- `sed -n '1,220p' docs/START_HERE.md`
- `sed -n '1,260p' docs/HANDOFF.md`
- `sed -n '1,260p' docs/GAME_CONCEPT.md`
- `sed -n '1,320p' docs/TASKS.md`
- `git status --short --branch`
- `codegraph_explore "Godot gameplay scripts scenes PlayerShip PrototypeTarget Main run/main_scene"`
- `./.venv/bin/gdformat scripts/main/main.gd scripts/player/player_ship.gd scripts/targets/prototype_target.gd`
- `./.venv/bin/gdlint scripts/main/main.gd scripts/player/player_ship.gd scripts/targets/prototype_target.gd`
- `godot --headless --path . --quit --log-file ./godot-play001-smoke.log`
- `sed -n '1,220p' docs/START_HERE.md`
- `sed -n '1,320p' docs/HANDOFF.md`
- `sed -n '1,320p' docs/GAME_CONCEPT.md`
- `sed -n '1,360p' docs/TASKS.md`
- `git status --short --branch`
- `git diff --cached --name-status`
- `find scenes scripts -type f | sort`
- `codegraph_explore "Main PlayerShip PrototypeTarget move_into_attack_range contains_world_point scene main.tscn PLAY-001"`
- `sed -n '1,260p' scripts/main/main.gd`
- `sed -n '1,320p' scripts/player/player_ship.gd`
- `sed -n '1,360p' scripts/targets/prototype_target.gd`
- `sed -n '1,220p' scenes/main/main.tscn`
- `./.venv/bin/gdformat scripts/main/main.gd scripts/player/player_ship.gd scripts/targets/prototype_target.gd`
- `./.venv/bin/gdlint scripts/main/main.gd scripts/player/player_ship.gd scripts/targets/prototype_target.gd`
- `godot --headless --path . --quit --log-file ./godot-play002-smoke.log`
- `git status --short --branch --untracked-files=all`
- `git status --ignored --short --untracked-files=all`
- `git diff --cached --stat`
- `git diff --cached --name-status`
- `codegraph sync /Users/nike/Documents/StarPath`
- `codegraph status /Users/nike/Documents/StarPath`

## Verification Notes

- `gdformat` passed after one sandbox-related retry; final result: `0 files reformatted, 3 files left unchanged`.
- `gdlint` passed with `Success: no problems found`.
- Godot headless smoke passed with exit code 0 after one sandbox-related retry. The clean run printed only the Godot version banner and no scene/script load errors.
- Manual Godot GUI verification for QA-001 was completed by the user and reported OK: scene launch, movement, target selection, target switching, and empty-space cancel passed with no blockers.
- For PLAY-002, `gdformat` passed with `0 files reformatted, 3 files left unchanged`.
- For PLAY-002, `gdlint` passed with `Success: no problems found`.
- For PLAY-002, Godot headless smoke passed with exit code 0 after sandbox-related retry. The clean run printed only the Godot version banner and no scene/script load errors.
- PLAY-002 manual testing found BUG-001: the ship sometimes does not get close enough for the laser to fire. Finish the full PLAY-002 smoke pass after BUG-001 is fixed.
- Infra `.gitignore` review found local generated artifacts already ignored; added `*.translation` based on Godot VCS guidance.

## Open Questions

- First upgrade formulas. Blocks non-placeholder ECON-001 tuning, but does not block PLAY-002.
- First current-round shop and permanent restart-shop upgrades. Blocks ECON-002.
- Exact starting attack ranges and first monster damage tuning. Blocks final PLAY-003 balance, but provisional values are acceptable for implementation.
- First target platform: Android first, then iOS, unless changed.
