# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Initial release
- 10 core behavioral rules adapted from Claude Code system prompts
- 8 slash commands for manual activation
- 5 skills for context-auto activation
- 3 sub-agents (reviewer, planner, verifier)
- Auto-injection hooks (SessionStart, PreToolUse, SubagentStart)
- npm package for one-line install (`npx claude-style`)
- Qwen extension for direct install

### Known Limitations
- ~60% behavioral similarity to Claude Code (see README)
- Tool descriptions adapted, not identical to Claude's architecture
- Deep behavioral traits (risk assessment, meta-cognition) remain Qwen-specific
- Hooks inject context, not true system prompts (Qwen limitation)

### Acknowledgments
- [Piebald-AI](https://github.com/Piebald-AI/claude-code-system-prompts) — Claude Code system prompts extraction (MIT License)
- [Qwen Code](https://github.com/QwenLM/qwen-code) — Extension system and hooks

## [1.0.0] — 2025-04-09

### Added
- Benchmark suite with 3-run A/B/C comparison
- `scripts/compare-3x.sh` — statistical validation script
- `scripts/compare-all.sh` — full A/B/C single run
- `docs/benchmark-results.md` — detailed benchmark results
- `docs/running-benchmarks.md` — how to run comparisons
- `scripts/README.md` — comparison scripts documentation
