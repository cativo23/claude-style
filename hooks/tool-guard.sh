#!/bin/bash
# Hook: PreToolUse — inject tool-specific constraints
# Triggered before a tool is used
#
# Detects which tool is being used and injects relevant constraints.

PROMPTS_DIR="$(cd "$(dirname "$0")/../../prompts/tools" && pwd)"

# Read tool name from stdin (hook context JSON)
INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.toolName // ""' 2>/dev/null)

CONTEXT=""

case "$TOOL_NAME" in
    edit|Edit)
        if [ -f "$PROMPTS_DIR/edit-constraints.md" ]; then
            CONTEXT=$(cat "$PROMPTS_DIR/edit-constraints.md")
        fi
        ;;
    run_shell_command|Bash)
        if [ -f "$PROMPTS_DIR/bash-constraints.md" ]; then
            CONTEXT=$(cat "$PROMPTS_DIR/bash-constraints.md")
        fi
        ;;
    grep_search|Grep|glob|Glob)
        if [ -f "$PROMPTS_DIR/search-best-practices.md" ]; then
            CONTEXT=$(cat "$PROMPTS_DIR/search-best-practices.md")
        fi
        ;;
esac

if [ -z "$CONTEXT" ]; then
    echo '{"type": "no-op"}'
    exit 0
fi

printf '{"type": "additionalContext", "context": %s}\n' "$(echo "$CONTEXT" | jq -Rs .)"
