#!/bin/sh
# Verify that a task left its learning doc and log entry. Local only: docs/ is not versioned.
cd "$(dirname "$0")/.." || exit 1

id="$1"
if [ -z "$id" ]; then
    echo "usage: $0 <task-id>" >&2
    exit 2
fi

fail() {
    echo "task $id: $1" >&2
    exit 1
}

doc=$(ls docs/features/"$id"-*.md 2>/dev/null | head -n 1)
[ -n "$doc" ] || fail "missing docs/features/$id-<slug>.md"
grep -q '^## Teoría de Rust' "$doc" || fail "$doc has no '## Teoría de Rust' section"
grep -qF "$id" docs/bitacora.md || fail "no entry in docs/bitacora.md"
echo "task $id: docs ok"
