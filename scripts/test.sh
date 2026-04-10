#!/bin/bash
# test.sh — Verify Claude Style installation
#
# Usage: ./scripts/test.sh
#
# Checks that all components are properly installed.

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
EXTENSION_DIR="$HOME/.qwen/extensions/claude-style"
PASS=0
FAIL=0

echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Claude Style — Test Suite            ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# Test functions
check() {
    local name="$1"
    local condition="$2"
    
    if eval "$condition" &>/dev/null; then
        echo -e "${GREEN}✓ $name${NC}"
        PASS=$((PASS + 1))
    else
        echo -e "${RED}✗ $name${NC}"
        FAIL=$((FAIL + 1))
    fi
}

# Core checks
echo -e "${YELLOW}Extension files:${NC}"
check "Extension directory exists" "[ -d '$EXTENSION_DIR' ]"
check "qwen-extension.json exists" "[ -f '$EXTENSION_DIR/qwen-extension.json' ]"
check "QWEN.md exists" "[ -f '$EXTENSION_DIR/QWEN.md' ]"

echo ""
echo -e "${YELLOW}Commands:${NC}"
for cmd in load-core-prompts claude-review claude-refactor claude-debug claude-plan claude-explore claude-security claude-commit; do
    check "/$cmd command" "[ -f '$EXTENSION_DIR/commands/$cmd.md' ]"
done

echo ""
echo -e "${YELLOW}Skills:${NC}"
for skill in claude-code-review claude-refactor claude-debugging claude-planning claude-explore; do
    check "$skill skill" "[ -f '$EXTENSION_DIR/skills/$skill/SKILL.md' ]"
done

echo ""
echo -e "${YELLOW}Agents:${NC}"
for agent in claude-reviewer claude-planner claude-verifier; do
    check "$agent agent" "[ -f '$EXTENSION_DIR/agents/$agent.yaml' ]"
done

echo ""
echo -e "${YELLOW}Prompts:${NC}"
PROMPT_COUNT=$(find "$PROJECT_DIR/prompts" -name "*.md" 2>/dev/null | wc -l)
check "$PROMPT_COUNT prompt files found" "[ $PROMPT_COUNT -gt 0 ]"

echo ""
echo -e "${YELLOW}Hooks:${NC}"
check "session-start.sh" "[ -f '$PROJECT_DIR/hooks/session-start.sh' ] && [ -x '$PROJECT_DIR/hooks/session-start.sh' ]"
check "tool-guard.sh" "[ -f '$PROJECT_DIR/hooks/tool-guard.sh' ]"
check "agent-context.sh" "[ -f '$PROJECT_DIR/hooks/agent-context.sh' ]"

echo ""
echo -e "${YELLOW}Project files:${NC}"
check "package.json" "[ -f '$PROJECT_DIR/package.json' ]"
check "README.md" "[ -f '$PROJECT_DIR/README.md' ]"
check "LICENSE" "[ -f '$PROJECT_DIR/LICENSE' ]"
check "CONTRIBUTING.md" "[ -f '$PROJECT_DIR/CONTRIBUTING.md' ]"
check "CHANGELOG.md" "[ -f '$PROJECT_DIR/CHANGELOG.md' ]"

# Summary
echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
echo -e "Results: ${GREEN}$PASS passed${NC}, ${RED}$FAIL failed${NC}"

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}✓ All tests passed!${NC}"
    echo ""
    echo -e "${YELLOW}Note: This tests file presence only.${NC}"
    echo "  For behavioral testing, load the extension in Qwen Code:"
    echo "  ${BLUE}qwen${NC}"
    echo "  ${BLUE}> /load-core-prompts${NC}"
    exit 0
else
    echo -e "${RED}✗ Some tests failed. Run ./scripts/install.sh to fix.${NC}"
    exit 1
fi
