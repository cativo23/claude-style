# Architecture

How Claude Style injects Claude Code behavioral patterns into Qwen Code.

## Overview

```
Claude Code System Prompts (Piebald-AI, MIT)
         ↓
   Extracted & Adapted
         ↓
   Qwen Extension Layer
         ↓
   Behavioral Rules in Qwen
```

## Components

### 1. Context Files (QWEN.md)

Loaded automatically when the extension is active. Contains `@` references to all core prompts. Qwen Code reads these files and includes them in the system context.

**Why context files?** Qwen Code's extension system loads `contextFileName` from `qwen-extension.json` automatically. This is the most reliable way to inject behavioral rules.

### 2. Slash Commands

User-triggered commands that load specific prompt sets for specific tasks. Each command `@`-references the relevant prompt files.

| Command | Prompts Loaded |
|---------|---------------|
| `/load-core-prompts` | All 10 core rules |
| `/claude-review` | Communication + Security + Read-before-modify |
| `/claude-refactor` | Read-before-modify + No-abstractions + No-additions |
| `/claude-debug` | Communication + Software-focus + Read-before-modify |
| `/claude-plan` | Communication + Software-focus + Read-before-modify |
| `/claude-explore` | Communication + Software-focus + Search-best-practices |
| `/claude-security` | Security + Communication + Read-before-modify |
| `/claude-commit` | Communication + Minimize-file-creation |

### 3. Skills

Auto-activated by Qwen Code when it detects the relevant task. Skills have YAML frontmatter with `name` and `description` that Qwen uses to decide when to activate them.

### 4. Sub-agents

Dedicated agents with their own system prompts and tool access. Used when Qwen delegates work to sub-agents.

### 5. Hooks (Automatic Injection)

Three hooks inject `additionalContext` at key lifecycle points:

| Hook | Trigger | What it injects |
|------|---------|----------------|
| `session-start.sh` | SessionStart | All core prompts |
| `tool-guard.sh` | PreToolUse | Tool-specific constraints |
| `agent-context.sh` | SubagentStart | Core communication rules |

### Why hooks + context files?

Qwen Code doesn't expose a true system prompt API. Hooks use `additionalContext` which is the closest mechanism. Context files provide the baseline; hooks provide automatic reinforcement.

## Limitations

### Hooks ≠ System Prompts

Hooks inject context into the conversation, not into the model's system prompt slot. This means:

- The model sees it as "context from the user" not "my configuration"
- Adherence is good but not as strong as Claude's native system prompts
- Rules may need restating for complex sessions

### Tool Descriptions Are Adapted, Not Copied

Claude's tool descriptions reference Claude-specific tools. We adapt them to Qwen conventions:

| Claude | Qwen |
|--------|------|
| `Read` | `read_file` |
| `Write` | `write_file` |
| `Edit` | `edit` |
| `Bash` | `run_shell_command` |
| `Grep` | `grep_search` |

### Deep Behavior Is Not Replicable

RLHF-dependent traits (risk assessment, refusal patterns, meta-cognition) come from model training, not prompts. These remain Qwen-specific.

## Updating

When Claude Code releases new prompts:

1. Run `./scripts/sync-prompts.sh` to pull latest from Piebald-AI
2. Review differences
3. Adapt changed prompts
4. Update CHANGELOG.md
