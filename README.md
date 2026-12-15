# drquack 🦆

> Trust me, I'm a duck.

Static analysis CLI written in Rust. It starts with JavaScript, TypeScript, React, Next and Vite
repositories and is meant to grow to other languages: code smells, bad practices, a health score
and automated refactors.

**Status:** early development.

## Development

```bash
cargo run
```

Set up the commit rules once per clone:

```bash
cargo install cocogitto --locked
git config core.hooksPath .githooks
```

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/).
