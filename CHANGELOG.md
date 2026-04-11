# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.15] — 2026-04-11

### Fixed
- Final test: combined release.yml workflow (create-release + npm-publish in single workflow with OIDC)

## [1.0.14] — 2026-04-11

### Fixed
- Release workflow: both jobs (create-release + npm-publish) in single workflow with OIDC

## [1.0.13] — 2026-04-11

### Fixed
- OIDC trusted publishing: workflow filename corrected to `npm-publish.yml`

## [1.0.12] — 2026-04-11

### Fixed
- Test split workflows (release.yml + npm-publish.yml via workflow_call) with clean merge

## [1.0.11] — 2026-04-11

### Fixed
- Test split workflows (release.yml calls npm-publish.yml via workflow_call)

## [1.0.10] — 2026-04-11

### Changed
- Split auto-release into release.yml + npm-publish.yml (reusable via workflow_call)

## [1.0.9] — 2026-04-11

### Fixed
- Auto-release: OIDC trusted publishing now works (workflow filename corrected to `auto-release.yml`)

## [1.0.8] — 2026-04-11

### Fixed
- Combined auto-release and npm-publish into single workflow (GITHUB_TOKEN cannot trigger another workflow)

## [1.0.7] — 2026-04-11

### Added
- npm Trusted Publishing (OIDC) — no NPM_TOKEN needed

## [1.0.6] — 2026-04-11

### Added
- GitHub Actions CI (shell lint, JSON/YAML validation, file checks, npm pack)
- GitHub Releases workflow (auto-release from tags, npm publish)
- SECURITY.md — vulnerability reporting process
- CODE_OF_CONDUCT.md — Contributor Covenant v2.1
- .editorconfig — consistent style across editors
- README badges (npm version, downloads, CI, Code of Conduct)
- README security section with design guarantees
- README verified results benchmark table

## [1.0.5] — 2026-04-11

### Fixed
- `compare-3x.sh` — add `WORK_DIR=""` after `popd` to prevent temp directory leak (#5)
- `compare.sh` — unanchor awk fence matching to match sed behavior (#6)
- `setup.sh` — preserve jq error diagnostic in `/tmp/claude-style-jq.err` (#7)
- `uninstall.sh` — guard jq filter to avoid creating empty hook arrays (#8)

### Added
- GitHub Actions CI (lint, test, npm pack)
- GitHub Releases workflow (auto-release from tags)
- SECURITY.md — vulnerability reporting process
- CODE_OF_CONDUCT.md — Contributor Covenant v2.1
- .editorconfig — consistent style across editors
- README badges (npm version, downloads, CI, Code of Conduct)
- README security section and verified results table

## [1.0.4] — 2026-04-11

### Fixed
- `setup.sh` — use `nullglob` + array check before `cp` to prevent glob failures with `set -e`
- `uninstall.sh` — fix jq filter to correctly rebuild hooks arrays without corrupting settings
- `setup.sh` — validate `EXTENSION_DIR` path + use `find -P` to not follow symlinks
- `setup.sh` — remove redundant jq error capture line (broken redirect order)
- `tool-guard.sh` — add catch-all `*)` case logging for unknown tools
- `compare*.sh` — use `awk` for code block extraction (handles multiple blocks)
- `compare-3x.sh` — warn when any run produces 0 lines (misleading averages)
- `test.sh` — use `check_executable` for all 3 hooks
- `README.md` — update `install.sh` → `setup.sh` reference
- `package.json` — remove useless `main` field
- `.npmignore` — document that it's superseded by `"files"` field
- `sync-prompts.sh` — add `|| true` to `popd` for error safety
- `session-start.sh` — fix misleading `byte boundary` comment → `character boundary`

## [1.0.3] — 2026-04-10

### Fixed
- Hook paths now resolve relative to extension directory, not source repo
- Hooks copied into extension directory during install for reliable path resolution
- Renamed npm script `install` → `setup` to avoid npm lifecycle conflict
- Added `"files"` field to package.json to control published contents
- Replaced `cd -` with `pushd`/`popd` to prevent OLDPWD failures
- Added prerequisite check for Claude Code in compare-all.sh and compare-3x.sh
- Added arithmetic safety (`${var:-0}`) in compare-3x.sh averages
- Added settings backup before hook overwrite in install.sh
- Captured jq stderr instead of suppressing silently
- Ensured `~/.qwen/` directory exists before writing settings.json
- Removed `eval` from test.sh in favor of direct bash tests
- Synced extension manifest version with package.json
- Added .npmignore to control published package contents

## [1.0.0] — 2025-04-09

### Added
- Initial release
- 10 core behavioral rules adapted from Claude Code system prompts
- 8 slash commands for manual activation
- 5 skills for context-auto activation
- 3 sub-agents (reviewer, planner, verifier)
- Auto-injection hooks (SessionStart, PreToolUse, SubagentStart)
- npm package for one-line install (`npx claude-style`)
- Benchmark suite with 3-run A/B/C comparison
- `scripts/compare-3x.sh` — statistical validation script
- `scripts/compare-all.sh` — full A/B/C single run
- `docs/benchmark-results.md` — detailed benchmark results
- `docs/running-benchmarks.md` — how to run comparisons
- `scripts/README.md` — comparison scripts documentation

### Known Limitations
- ~60% behavioral similarity to Claude Code (see README)
- Tool descriptions adapted, not identical to Claude's architecture
- Deep behavioral traits (risk assessment, meta-cognition) remain Qwen-specific
- Hooks inject context, not true system prompts (Qwen limitation)

### Acknowledgments
- [Piebald-AI](https://github.com/Piebald-AI/claude-code-system-prompts) — Claude Code system prompts extraction (MIT License)
- [Qwen Code](https://github.com/QwenLM/qwen-code) — Extension system and hooks
