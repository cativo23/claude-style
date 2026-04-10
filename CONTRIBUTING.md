# Contributing to Claude Style

Thanks for your interest in contributing! This project aims to bring Claude Code's behavioral patterns to Qwen Code through system prompt adaptation.

## Quick Start

```bash
git clone https://github.com/cativo23/claude-style
cd claude-style
```

## What We Need Help With

### 1. Better Prompt Translations
Some Claude prompts reference Claude-specific tools or behaviors. We need help adapting them to Qwen conventions while preserving the behavioral intent.

### 2. New Skills
Add skills for common workflows:
- Testing strategies
- Deployment patterns
- Documentation generation
- Code migration workflows

### 3. Bug Fixes
- Hook scripts failing on specific platforms
- Extension not loading correctly
- Commands not finding prompt files

### 4. Documentation
- Better usage examples
- Clearer explanations of limitations
- Translations to other languages

## How Prompts Work

Each file in `prompts/` is **adapted** (not copied) from Claude Code's system prompts, originally extracted by [Piebald-AI](https://github.com/Piebald-AI/claude-code-system-prompts).

When adding or modifying prompts:

1. **Source it** from the Piebald-AI repo
2. **Adapt** Claude-specific references to Qwen conventions
   - Change tool names (`Read` → `read_file`, etc.)
   - Remove Claude-specific infrastructure references
   - Keep the behavioral rules intact
3. **Test** with `./scripts/test.sh`
4. **Document** the source in a comment at the top of the file

### Example Adaptation

**Original (Claude):**
```markdown
Use the Read tool to examine the file before making changes.
```

**Adapted (Qwen):**
```markdown
Use the read_file tool to examine the file before making changes.
```

## Testing

```bash
./scripts/test.sh
```

This checks:
- Extension loads correctly
- All commands are functional
- Hooks inject context properly
- Rules are followed in sample tasks

## PR Guidelines

- **Keep changes focused** — one feature/fix per PR
- **Test before submitting** — run `./scripts/test.sh`
- **Update CHANGELOG.md** — describe your changes
- **Follow existing conventions** — match the style of existing files

## Project Structure

```
claude-style/
├── prompts/         ← Behavioral rules (adapted from Claude)
├── extension/       ← Qwen Code extension files
├── hooks/           ← Auto-injection scripts
├── scripts/         ← Install, sync, test, uninstall
├── docs/            ← Architecture and guides
└── .github/         ← Issue and PR templates
```

## Questions?

Open an issue — we're happy to help you get started!
