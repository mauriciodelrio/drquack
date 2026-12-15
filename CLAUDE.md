# drquack

Static analysis CLI written in Rust ("Trust me, I'm a duck."). It has two goals of equal weight:
the owner learns Rust through it, and it becomes a real, scalable tool.

## Every task follows the same ritual

1. **Start** with the `start-task` skill, before reading code or changing anything.
2. Work on **one** task card from `docs/tareas/`. Nothing outside its scope.
3. **Finish** with the `finish-task` skill: learning docs, quality gate, commit, PR, merge to `main`.

To break a phase into new task cards, use the `plan-tasks` skill.

A request like "work on drquack" or "next task" means: run `start-task` on the first pending row of
`docs/roadmap.md`.

## Hard rules

- Talk to the owner in Spanish. Learning docs under `docs/` are Spanish.
- Code, comments, CLI output, commit messages, PRs, README and CHANGELOG are English.
- `docs/` is local only and git-ignored. Never add it to a commit or copy its content into a public file.
- This repository is public: no personal data in any committed file.
- One new main Rust concept per task. No abstractions before they are needed.
- Never push directly to `main`, never force push, never merge with a failing quality gate or check.

## Where the context lives

| What | Where |
|---|---|
| Project idea and owner profile | `docs/idea.md` |
| Work log, including unfinished work | `docs/bitacora.md` |
| Task status (single source of truth) | `docs/roadmap.md` |
| Task cards | `docs/tareas/` |
| Architecture and decisions | `docs/arquitectura.md`, `docs/propuestas.md` |
| Learning docs | `docs/features/` |
| Released changes | `CHANGELOG.md` |
| Code and docs conventions | `.claude/rules/` |

If `docs/` is missing (fresh clone, cloud session or worktree), stop and tell the owner: the context
only exists in the original local folder.

## Commands

- `scripts/quality-gate.sh`: format, lint, tests and build.
- `scripts/check-task-docs.sh <task-id>`: the task has its learning doc and log entry.
