#!/bin/bash
# Hook: SessionStart — inject core Claude behavioral rules
# Triggered when a new session starts
#
# Reads core prompt files and injects them as additionalContext.

PROMPTS_DIR="$(cd "$(dirname "$0")/../../prompts/core" && pwd)"

# Read all core prompts into a single context
CONTEXT=""
for file in "$PROMPTS_DIR"/*.md; do
    if [ -f "$file" ]; then
        CONTEXT="${CONTEXT}$(basename "$file"):
$(cat "$file")

"
    fi
done

if [ -z "$CONTEXT" ]; then
    echo '{"type": "no-op"}'
    exit 0
fi

# Truncate if too large (context limits)
MAX_LENGTH=8000
if [ ${#CONTEXT} -gt $MAX_LENGTH ]; then
    CONTEXT="${CONTEXT:0:$MAX_LENGTH}... (truncated)"
fi

# Output as additionalContext
printf '{"type": "additionalContext", "context": %s}\n' "$(echo "$CONTEXT" | jq -Rs .)"
