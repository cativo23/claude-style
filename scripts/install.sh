#!/bin/bash
# install.sh — One-line install of Claude Style
#
# Usage: npx claude-style
#    or: ./scripts/install.sh
#
# This script:
# 1. Verifies prerequisites (Qwen Code, jq)
# 2. Installs the extension in ~/.qwen/extensions/
# 3. Configures hooks in ~/.qwen/settings.json
# 4. Verifies installation

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
EXTENSION_NAME="claude-style"
EXTENSION_DIR="$HOME/.qwen/extensions/$EXTENSION_NAME"

echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║        Claude Style — Installer         ║${NC}"
echo -e "${BLUE}║   Qwen Code with Claude's flavor 🎨     ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# Step 1: Verify prerequisites
echo -e "${YELLOW}[1/4] Checking prerequisites...${NC}"

if ! command -v qwen &> /dev/null; then
    echo -e "${RED}✗ Qwen Code not found${NC}"
    echo "  Install: https://github.com/QwenLM/qwen-code"
    exit 1
fi
echo -e "${GREEN}✓ Qwen Code found${NC}"

if ! command -v jq &> /dev/null; then
    echo -e "${YELLOW}⚠ jq not found — hooks will work but context injection may fail${NC}"
else
    echo -e "${GREEN}✓ jq found${NC}"
fi

# Step 2: Install extension
echo ""
echo -e "${YELLOW}[2/4] Installing extension...${NC}"

if [ -d "$EXTENSION_DIR" ]; then
    echo -e "${YELLOW}⚠ Extension already exists at $EXTENSION_DIR${NC}"
    echo "  Updating from source..."
    rm -rf "$EXTENSION_DIR"
fi

mkdir -p "$(dirname "$EXTENSION_DIR")"
cp -r "$PROJECT_DIR/extension" "$EXTENSION_DIR"

# Copy prompts into extension for @ references
mkdir -p "$EXTENSION_DIR/prompts"
cp -r "$PROJECT_DIR/prompts" "$EXTENSION_DIR/"

echo -e "${GREEN}✓ Extension installed at $EXTENSION_DIR${NC}"

# Step 3: Configure hooks
echo ""
echo -e "${YELLOW}[3/4] Configuring hooks...${NC}"

SETTINGS_FILE="$HOME/.qwen/settings.json"
HOOKS_DIR="$PROJECT_DIR/hooks"

# Create settings.json if it doesn't exist
if [ ! -f "$SETTINGS_FILE" ]; then
    echo '{}' > "$SETTINGS_FILE"
fi

# Add hooks configuration
HOOKS_CONFIG=$(cat << 'EOF'
{
  "SessionStart": [
    {
      "matcher": "*",
      "hooks": [
        {
          "type": "command",
          "command": "HOOKS_PATH/session-start.sh",
          "name": "claude-style-session",
          "timeout": 5000
        }
      ]
    }
  ],
  "PreToolUse": [
    {
      "matcher": "*",
      "hooks": [
        {
          "type": "command",
          "command": "HOOKS_PATH/tool-guard.sh",
          "name": "claude-style-tools",
          "timeout": 5000
        }
      ]
    }
  ],
  "SubagentStart": [
    {
      "matcher": "*",
      "hooks": [
        {
          "type": "command",
          "command": "HOOKS_PATH/agent-context.sh",
          "name": "claude-style-agents",
          "timeout": 5000
        }
      ]
    }
  ]
}
EOF
)

HOOKS_CONFIG="${HOOKS_CONFIG//HOOKS_PATH/$HOOKS_DIR}"

# Merge hooks into existing settings (using jq if available, or simple merge)
if command -v jq &> /dev/null; then
    MERGED=$(jq --argjson hooks "$HOOKS_CONFIG" '.hooks = (.hooks * $hooks)' "$SETTINGS_FILE" 2>/dev/null) || MERGED=""
    if [ -n "$MERGED" ]; then
        echo "$MERGED" > "$SETTINGS_FILE"
        echo -e "${GREEN}✓ Hooks configured in $SETTINGS_FILE${NC}"
    else
        echo -e "${YELLOW}⚠ Could not merge settings — manual configuration needed${NC}"
        echo "  Add this to your $SETTINGS_FILE:"
        echo "  $HOOKS_CONFIG"
    fi
else
    echo -e "${YELLOW}⚠ jq not available — manual hook configuration needed${NC}"
    echo "  Add hooks to your $SETTINGS_FILE"
fi

# Step 4: Verify
echo ""
echo -e "${YELLOW}[4/4] Verifying installation...${NC}"

if [ -d "$EXTENSION_DIR" ] && [ -f "$EXTENSION_DIR/qwen-extension.json" ]; then
    echo -e "${GREEN}✓ Extension files found${NC}"
else
    echo -e "${RED}✗ Extension files not found${NC}"
    exit 1
fi

if [ -d "$EXTENSION_DIR/prompts" ]; then
    PROMPT_COUNT=$(find "$EXTENSION_DIR/prompts" -name "*.md" | wc -l)
    echo -e "${GREEN}✓ $PROMPT_COUNT prompt files installed${NC}"
fi

# Summary
echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo "1. Start Qwen Code: ${BLUE}qwen${NC}"
echo "2. Load core prompts: ${BLUE}> /load-core-prompts${NC}"
echo "3. Verify: ${BLUE}> /memory show${NC}"
echo ""
echo -e "${YELLOW}Available commands:${NC}"
echo "  /load-core-prompts    Load Claude behavioral rules"
echo "  /claude-review        Review code"
echo "  /claude-refactor      Refactor code"
echo "  /claude-debug         Debug systematically"
echo "  /claude-plan          Plan features"
echo "  /claude-explore       Explore codebase"
echo "  /claude-security      Security review"
echo "  /claude-commit        Create commits"
echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
