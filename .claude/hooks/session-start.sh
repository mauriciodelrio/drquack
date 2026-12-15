#!/bin/sh
# Print the project state into every new Claude Code session.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

echo "drquack: run the start-task skill before working on any task."
git status -sb 2>/dev/null
git log --oneline -3 2>/dev/null

if [ -f docs/roadmap.md ]; then
    echo "First pending task in docs/roadmap.md:"
    grep -m1 '^|.*⬜' docs/roadmap.md || echo "none"
else
    echo "WARNING: docs/ is missing. The project context is only in the original local folder."
fi
