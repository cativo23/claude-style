#!/bin/bash
# compare.sh — A/B test: Qwen vanilla vs Qwen with Claude Style
#
# Strategy:
# 1. Clean up any previous test artifacts
# 2. Uninstall extension
# 3. Run vanilla Qwen (YOLO mode)
# 4. Clean up the file it created
# 5. Reinstall extension
# 6. Run Qwen with Claude Style (YOLO mode)
# 7. Compare

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

PROMPT="Create a Python file 'user_database.py' with a class that manages a user database. Support adding users, finding by email, updating fields, and deleting users. Store in a dict."
OUTPUT_DIR="/tmp/claude-style-compare"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORK_DIR=$(mktemp -d)
mkdir -p "$OUTPUT_DIR"

echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║    Claude Style — A/B Comparison         ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${YELLOW}Prompt:${NC}"
echo "  $PROMPT"
echo ""

# ============================================================
# Step 1: Uninstall
# ============================================================
echo -e "${YELLOW}[1/4] Uninstalling Claude Style...${NC}"
"$PROJECT_DIR/scripts/uninstall.sh" 2>&1 | grep -E "^(✓|✗|⚠|Removing|Extension)" || true
echo ""

# ============================================================
# Step 2: Vanilla Qwen
# ============================================================
echo -e "${YELLOW}[2/4] Running Qwen WITHOUT Claude Style...${NC}"
cd "$WORK_DIR"
qwen --prompt "$PROMPT" --output-format text -y 2>&1 | tee "$OUTPUT_DIR/vanilla.txt" > /dev/null 2>&1
# Save the generated code
if [ -f "$WORK_DIR/user_database.py" ]; then
    cp "$WORK_DIR/user_database.py" "$OUTPUT_DIR/vanilla_code.py"
    VANILLA_CODE_LINES=$(wc -l < "$OUTPUT_DIR/vanilla_code.py")
    echo -e "${GREEN}✓ Generated $VANILLA_CODE_LINES lines of code${NC}"
else
    echo -e "${YELLOW}⚠ No file generated${NC}"
fi
echo -e "${GREEN}✓ Vanilla output saved${NC}"
cd - > /dev/null
echo ""

# ============================================================
# Step 3: Clean up + Reinstall
# ============================================================
echo -e "${YELLOW}[3/4] Cleaning up + reinstalling Claude Style...${NC}"
rm -rf "$WORK_DIR"
WORK_DIR=$(mktemp -d)
"$PROJECT_DIR/scripts/install.sh" 2>&1 | grep -E "^(✓|✗|⚠|Installing|Extension|Configuring)" || true
echo ""

# ============================================================
# Step 4: Qwen with Claude Style
# ============================================================
echo -e "${YELLOW}[4/4] Running Qwen WITH Claude Style...${NC}"
cd "$WORK_DIR"
qwen --prompt "$PROMPT" --output-format text -y 2>&1 | tee "$OUTPUT_DIR/claude-style.txt" > /dev/null 2>&1
# Save the generated code
if [ -f "$WORK_DIR/user_database.py" ]; then
    cp "$WORK_DIR/user_database.py" "$OUTPUT_DIR/claude-style_code.py"
    STYLE_CODE_LINES=$(wc -l < "$OUTPUT_DIR/claude-style_code.py")
    echo -e "${GREEN}✓ Generated $STYLE_CODE_LINES lines of code${NC}"
else
    echo -e "${YELLOW}⚠ No file generated${NC}"
fi
echo -e "${GREEN}✓ Claude Style output saved${NC}"
cd - > /dev/null
echo ""

# ============================================================
# Comparison
# ============================================================
echo -e "${BLUE}────────────────────────────────────────────${NC}"
echo -e "${YELLOW}─── Vanilla Qwen ───${NC}"
cat "$OUTPUT_DIR/vanilla.txt"
echo ""

echo -e "${YELLOW}─── Claude Style ───${NC}"
cat "$OUTPUT_DIR/claude-style.txt"
echo ""

# Metrics
echo -e "${BLUE}─── Metrics ───${NC}"
VANILLA_LINES=$(wc -l < "$OUTPUT_DIR/vanilla.txt")
STYLE_LINES=$(wc -l < "$OUTPUT_DIR/claude-style.txt")
VANILLA_WORDS=$(wc -w < "$OUTPUT_DIR/vanilla.txt")
STYLE_WORDS=$(wc -w < "$OUTPUT_DIR/claude-style.txt")

echo "  Vanilla:       $VANILLA_LINES lines, $VANILLA_WORDS words"
echo "  Claude Style:  $STYLE_LINES lines, $STYLE_WORDS words"
echo ""

# Code comparison
if [ -f "$OUTPUT_DIR/vanilla_code.py" ] && [ -f "$OUTPUT_DIR/claude-style_code.py" ]; then
    VANILLA_CODE_LINES=$(wc -l < "$OUTPUT_DIR/vanilla_code.py")
    STYLE_CODE_LINES=$(wc -l < "$OUTPUT_DIR/claude-style_code.py")
    
    echo -e "${BLUE}─── Generated Code ───${NC}"
    echo "  Vanilla:       $VANILLA_CODE_LINES lines"
    echo "  Claude Style:  $STYLE_CODE_LINES lines"
    echo ""
    
    # Comments comparison
    VANILLA_COMMENTS=$(grep -c '#' "$OUTPUT_DIR/vanilla_code.py" || true)
    STYLE_COMMENTS=$(grep -c '#' "$OUTPUT_DIR/claude-style_code.py" || true)
    
    echo -e "${BLUE}─── Code Comments ───${NC}"
    echo "  Vanilla:       $VANILLA_COMMENTS comment lines"
    echo "  Claude Style:  $STYLE_COMMENTS comment lines"
    echo ""
    
    # Show diff
    echo -e "${BLUE}─── Code Diff ───${NC}"
    diff "$OUTPUT_DIR/vanilla_code.py" "$OUTPUT_DIR/claude-style_code.py" 2>/dev/null | head -30 || true
    echo ""
fi

# Explanatory text
VANILLA_TEXT_LINES=$(sed '/```/,/```/d' "$OUTPUT_DIR/vanilla.txt" | grep -c . || true)
STYLE_TEXT_LINES=$(sed '/```/,/```/d' "$OUTPUT_DIR/claude-style.txt" | grep -c . || true)

echo -e "${BLUE}─── Explanatory Text ───${NC}"
echo "  Vanilla:       $VANILLA_TEXT_LINES lines"
echo "  Claude Style:  $STYLE_TEXT_LINES lines"
echo ""

if [ "$STYLE_TEXT_LINES" -lt "$VANILLA_TEXT_LINES" ]; then
    echo -e "${GREEN}✓ Claude Style is $(( VANILLA_TEXT_LINES - STYLE_TEXT_LINES )) lines more concise in explanation${NC}"
elif [ "$STYLE_TEXT_LINES" -eq "$VANILLA_TEXT_LINES" ]; then
    echo -e "${YELLOW}⚠ Similar explanation length${NC}"
else
    echo -e "${YELLOW}⚠ Claude Style used $(( STYLE_TEXT_LINES - VANILLA_TEXT_LINES )) more lines of explanation${NC}"
fi

echo ""
echo -e "${BLUE}────────────────────────────────────────────${NC}"
