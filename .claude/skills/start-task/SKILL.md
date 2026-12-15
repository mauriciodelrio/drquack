---
name: start-task
description: Mandatory opening ritual for any drquack task. Use at the start of a session, when asked to work on drquack, continue, or take the next task.
---

# Start a task

Do every step, in order, before changing anything.

1. Read `docs/idea.md`.
2. Read `docs/bitacora.md`. Look for work left unfinished ("En curso").
3. Read `CHANGELOG.md`.
4. Read `docs/roadmap.md` and pick the task: the one the owner named, else the first pending row.
5. Read its card in `docs/tareas/`, `docs/arquitectura.md` and `docs/preguntas-y-respuestas.md`.
6. Read the other project skills (`.claude/skills/*/SKILL.md`) and `.claude/rules/`.
7. Read the learning doc of the previous task, including the owner's questions. Answer pending ones.
8. Check the repository: `git status`, `git switch main`, `git pull`. If there are uncommitted changes,
   find out what they are before touching them.
9. Create the branch `task/<task-id>-<slug>`, or switch to it if the task was already started.
10. Tell the owner in Spanish, briefly: the task, the Rust concept, the plan and how it will be verified.

If the task has no card, use `plan-tasks` first. If a card depends on a decision that is still open in
`docs/propuestas.md`, ask the owner before writing code.
