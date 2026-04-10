#!/bin/bash
# uninstall.sh — Remove Claude Style from Qwen Code
#
# Usage: ./scripts/uninstall.sh
#
# Removes the extension, hooks, and settings.
# Does NOT delete the project directory.

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

EXTENSION_DIR="$HOME/.qwen/extensions/claude-style"
SETTINGS_FILE="$HOME/.qwen/settings.json"

echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Claude Style — Uninstall             ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# Remove extension
if [ -d "$EXTENSION_DIR" ]; then
    echo -e "${YELLOW}Removing extension...${NC}"
    rm -rf "$EXTENSION_DIR"
    echo -e "${GREEN}✓ Extension removed from $EXTENSION_DIR${NC}"
else
    echo -e "${YELLOW}⚠ Extension not found at $EXTENSION_DIR${NC}"
fi

# Remove hooks from settings
if [ -f "$SETTINGS_FILE" ]; then
    echo -e "${YELLOW}Removing hooks from settings...${NC}"
    if command -v jq &> /dev/null; then
        # Remove claude-style hooks
        UPDATED=$(jq 'del(.hooks)' "$SETTINGS_FILE" 2>/dev/null) || UPDATED=""
        if [ -n "$UPDATED" ]; then
            echo "$UPDATED" > "$SETTINGS_FILE"
            echo -e "${GREEN}✓ Hooks removed from settings${NC}"
        fi
    else
        echo -e "${YELLOW}⚠ jq not available — remove hooks manually from $SETTINGS_FILE${NC}"
    fi
fi

echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
echo -e "${GREEN}✓ Uninstall complete${NC}"
echo ""
echo -e "${YELLOW}Note: The project directory was not deleted.${NC}"
echo "  Delete it manually if desired: ${BLUE}rm -rf ~/projects/personal/claude-style${NC}"
