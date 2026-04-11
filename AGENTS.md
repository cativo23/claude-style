# AGENTS.md

> Instructions for AI coding agents working on this repository.

## Project Overview

**claude-style** — Qwen Code extension that injects Claude Code's behavioral patterns (communication style, task rules, tool constraints) into Qwen Code.

- **Type:** Shell script + Qwen Code extension (no Node.js runtime)
- **Install:** `npx claude-style`
- **License:** MIT

## Commands

```bash
# Install / reinstall
./scripts/setup.sh

# Run tests (checks file presence, permissions, structure)
./scripts/test.sh

# Run benchmarks (A/B/C comparison: Qwen vanilla vs Claude Style vs Claude Code)
./scripts/compare.sh          # Quick A/B test
./scripts/compare-all.sh      # Full A/B/C test
./scripts/compare-3x.sh       # 3-run statistical comparison

# Sync prompts from upstream (Piebald-AI)
./scripts/sync-prompts.sh

# Uninstall
./scripts/uninstall.sh
```

## Code Style

- **Shell scripts:** 4-space indent, `set -e`, use `readlink -f "${BASH_SOURCE[0]}"` for path resolution, prefer `pushd`/`popd` over `cd -`
- **JSON:** 2-space indent, no trailing commas
- **Markdown:** Wrap at 80 chars, no trailing whitespace
- **No unnecessary additions:** Don't add features, refactoring, or error handling beyond what's explicitly requested
- **No comments in code** unless logic isn't self-evident

## Architecture

```
.github/workflows/release.yml   ← CI + auto-release + npm publish (OIDC)
.github/workflows/ci.yml        ← Lint + test + npm pack
extension/                       ← Qwen Code extension (commands, skills, agents)
prompts/                         ← Claude behavioral rules (adapted)
hooks/                           ← Qwen hooks (session-start, tool-guard, agent-context)
scripts/                         ← CLI tools (setup, test, compare, sync)
```

## Git Workflow

- **Branches:** `main` (stable), `develop` (integration), `release/*`, `feature/*`, `fix/*`
- **Commits:** One concern per commit, imperative mood
- **PRs:** Merge to `develop` via squash merge
- **Releases:** Branch from `develop` → PR to `main` → squash merge → auto-release creates GitHub Release + publishes to npm

## Release / Deploy

Merging a PR from `release/*` to `main` triggers the auto-release workflow:
1. Creates a GitHub Release with notes parsed from `CHANGELOG.md`
2. Publishes to npm via OIDC trusted publishing (`release.yml`)

**No manual `npm publish` or `git tag` needed.**

## Testing

- Run `./scripts/test.sh` before committing
- Tests check: file presence, executable permissions, package.json structure, version sync
- The benchmark scripts (`compare*.sh`) verify behavioral output

## Guardrails

- Never add features, refactoring, or error handling beyond what's asked
- Read existing code before modifying
- Don't create new files unless explicitly requested
- Don't commit `.env` files or secrets
- All shell scripts must pass `bash -n` syntax check

## References

- [README.md](README.md) — User-facing documentation
- [CONTRIBUTING.md](CONTRIBUTING.md) — Human contributor guide
- [docs/benchmark-results.md](docs/benchmark-results.md) — Verified performance data
- [docs/architecture.md](docs/architecture.md) — Design decisions
- [SECURITY.md](SECURITY.md) — Security policy
