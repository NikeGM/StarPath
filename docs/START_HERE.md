# StarPath Start Here

StarPath is a Godot 4 mobile game project. The intended direction is a simple, polished mining/idle game inspired by Planet Miner-style loops.

## Current Stack

- Godot 4.6.3 with GDScript as the default game language.
- GdUnit4 for Godot tests.
- gdtoolkit for `gdformat` and `gdlint`.
- CodeGraph, Context7, and agentmemory are configured for Codex-assisted work.
- Semgrep and promptfoo are installed for security/static checks and future LLM prompt evals.

## How To Start A New Chat

1. Work in `/Users/nike/Documents/StarPath`.
2. Read this file first.
3. Read `docs/HANDOFF.md`.
4. Check `git status --short --branch`.
5. Use the role prompt from `docs/CHAT_PROMPTS.md`.
6. Keep work scoped to the assigned role and task.
7. Before finishing, update `docs/HANDOFF.md` with what changed and what should happen next.
8. If the work changes the game concept, update `docs/GAME_CONCEPT.md`.
9. If the work changes priorities, scope, or bug status, update `docs/TASKS.md` and/or `docs/BUGS.md`.

## Working Rules

- Do not edit generated caches such as `.godot/`, `.codegraph/`, `.promptfoo/`, `.semgrep/`, `.cache/`, or `.venv/`.
- Do not commit local IDE files, OS metadata, logs, temporary files, or exported builds.
- Prefer small task branches for implementation work.
- For GDScript changes, run `./.venv/bin/gdformat` and `./.venv/bin/gdlint` on touched scripts.
- For code navigation, use CodeGraph when it has useful project coverage; otherwise use `rg`.
- For external APIs and libraries, use Context7 or official docs.
- Use GdUnit4 tests for economy, save, progression, and core gameplay logic.
- Keep long-lived decisions in docs, not only in chat history.

## Important Files

- `docs/CHAT_PROMPTS.md`: copy-paste prompts for each role chat.
- `docs/GAME_CONCEPT.md`: living game concept, design pillars, loops, and open design questions.
- `docs/HANDOFF.md`: shared state between chats.
- `docs/TASKS.md`: task queue and ownership notes.
- `docs/BUGS.md`: bug, regression, and polish issue tracker.
- `project.godot`: Godot project config.
- `addons/gdUnit4/`: GdUnit4 plugin.
