#!/bin/bash
# Hook: SubagentStart — inject behavioral context into sub-agents
# Triggered when a sub-agent starts
#
# Ensures sub-agents follow the same Claude-style rules.

PROMPTS_DIR="$(cd "$(dirname "$0")/../../prompts/core" && pwd)"

# Read agent name from stdin (hook context JSON)
INPUT=$(cat)
AGENT_NAME=$(echo "$INPUT" | jq -r '.agentName // ""' 2>/dev/null)

# Always inject core communication rules for sub-agents
CONTEXT=""
for file in \
    "$PROMPTS_DIR/communication-style.md" \
    "$PROMPTS_DIR/read-before-modify.md" \
    "$PROMPTS_DIR/no-unnecessary-additions.md"; do
    if [ -f "$file" ]; then
        CONTEXT="${CONTEXT}$(cat "$file")

"
    fi
done

if [ -z "$CONTEXT" ]; then
    echo '{"type": "no-op"}'
    exit 0
fi

printf '{"type": "additionalContext", "context": %s}\n' "$(echo "$CONTEXT" | jq -Rs .)"
