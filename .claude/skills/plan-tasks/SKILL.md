---
name: plan-tasks
description: Break a drquack roadmap phase into atomic task cards that a fresh session can execute on its own. Use before starting a phase without cards, or when a task turns out too big.
---

# Plan tasks

1. Read `docs/idea.md`, `docs/roadmap.md`, `docs/arquitectura.md`, `docs/propuestas.md`,
   `docs/granularidad.md` and the latest entries of `docs/bitacora.md`.
2. Settle with the owner any open decision the phase depends on.
3. For each roadmap row, write `docs/tareas/<task-id>-<slug>.md` from `_plantilla.md`.
4. Each card must stand alone: a session with no memory of this conversation can execute it from the
   card plus the files that `start-task` reads.
5. A card has one main Rust concept and aims for under 80 new lines of code. Otherwise split it.
6. Update `docs/roadmap.md` and `docs/tareas/README.md`.
