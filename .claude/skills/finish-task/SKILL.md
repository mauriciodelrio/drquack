---
name: finish-task
description: Mandatory closing ritual for any drquack task - learning docs, quality gate, commit, pull request and merge to main. Use when the task's code is done.
---

# Finish a task

Do every step, in order.

**Docs-only tasks** (nothing outside `docs/` changes) have no branch, commit, PR or CHANGELOG entry:
do the learning doc and log entry, run `scripts/check-task-docs.sh <task-id>`, then go to step 5.

## 1. Documentation

- Write `docs/features/<task-id>-<slug>.md` from `_plantilla.md` (Spanish, with `## Teoría de Rust`,
  how to test, exercises and a Q&A section).
- Add the change to `CHANGELOG.md` under "Unreleased" (English).
- Add a `docs/bitacora.md` entry naming the task id.
- Update `docs/arquitectura.md` and `docs/propuestas.md` if structure or decisions changed.

## 2. Quality gate

Run all of these and check each acceptance criterion on the card by actually running it:

```bash
scripts/quality-gate.sh
scripts/check-task-docs.sh <task-id>
```

A failure means the task is not done. Never weaken a check or a test to make it pass.

## 3. Commit and pull request

1. `git status`: confirm nothing from `docs/` and nothing unrelated is staged.
2. Commit with a Conventional Commits message. Keep the attribution lines your session provides.
3. `git push -u origin <branch>`.
4. `gh pr create --base main` with a Conventional Commits title and a body that fills every section of
   `.github/pull_request_template.md`. Tick only the boxes you verified.

## 4. Merge

1. If the repository has workflows, wait with `gh pr checks --watch`. All checks must pass.
2. `gh pr merge --squash --delete-branch`, then `git switch main && git pull`.

The owner has authorized this merge as the normal end of a task. Stop and ask instead if the gate or a
check fails, if the diff went beyond the card, or if the owner asked to review first.

## 5. Close

- Mark the row as done in `docs/roadmap.md` and add the PR number to the log entry.
- Tell the owner in Spanish: what was built, what to read, one exercise, and the next task.

## If the task cannot be finished

Leave the branch as it is and write an "En curso" entry in `docs/bitacora.md`: what is done, what is
missing, what blocks it and the next command to run.
