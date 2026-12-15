#!/bin/sh
# Every check that must pass before a commit. Used by the pre-commit hook and by CI.
set -e
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
cd "$(dirname "$0")/.."

cargo fmt --check
cargo clippy --all-targets -- -D warnings
cargo test --quiet
cargo build --quiet
