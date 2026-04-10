#!/bin/bash
# uninstall.sh — Remove Claude Style from Qwen Code
#
# Usage: ./scripts/uninstall.sh
#
# Removes the extension and restores hooks from backup.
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
BACKUP_FILE="${SETTINGS_FILE}.claude-style.bak"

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

# Restore hooks from backup
if [ -f "$BACKUP_FILE" ]; then
    echo -e "${YELLOW}Restoring hooks from backup...${NC}"
    cp "$BACKUP_FILE" "$SETTINGS_FILE"
    echo -e "${GREEN}✓ Hooks restored from backup${NC}"
    rm -f "$BACKUP_FILE"
elif [ -f "$SETTINGS_FILE" ] && command -v jq &> /dev/null; then
    # Remove claude-style hooks if no backup
    echo -e "${YELLOW}Removing claude-style hooks from settings...${NC}"
    UPDATED=$(jq 'del(.hooks["SessionStart"][] | select(.[].name | test("claude-style"))) | del(.hooks["PreToolUse"][] | select(.[].name | test("claude-style"))) | del(.hooks["SubagentStart"][] | select(.[].name | test("claude-style")))' "$SETTINGS_FILE" 2>/dev/null) || UPDATED=""
    if [ -n "$UPDATED" ]; then
        echo "$UPDATED" > "$SETTINGS_FILE"
        echo -e "${GREEN}✓ Claude Style hooks removed from settings${NC}"
    else
        echo -e "${YELLOW}⚠ Could not remove hooks — remove manually from $SETTINGS_FILE${NC}"
    fi
fi

echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
echo -e "${GREEN}✓ Uninstall complete${NC}"
echo ""
echo -e "${YELLOW}Note: The project directory was not deleted.${NC}"
echo "  Delete it manually if desired: ${BLUE}rm -rf ~/projects/personal/claude-style${NC}"
