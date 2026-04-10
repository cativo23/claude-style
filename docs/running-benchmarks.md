# Running Benchmarks

Compare Qwen Vanilla, Qwen + Claude Style, and Claude Code Native side by side.

## Prerequisites

- **Qwen Code** — installed and working
- **Claude Code** — installed and authenticated (for native comparison)
- **jq** — for settings file manipulation (`apt install jq` or `brew install jq`)
- **bash** — standard shell

## Quick Start

### Single comparison (1 run)
```bash
./scripts/compare-all.sh
```

### Statistical comparison (3 runs, recommended)
```bash
./scripts/compare-3x.sh
```

Both scripts will:
1. Uninstall the extension (for vanilla run)
2. Run Qwen without Claude Style
3. Reinstall the extension
4. Run Qwen with Claude Style
5. Run Claude Code Native
6. Compare outputs and display metrics

## Output Locations

Results are saved to:
- **Single run:** `/tmp/claude-style-compare/`
- **3x run:** `/tmp/claude-style-compare-3x/run-{1,2,3}/`

Each directory contains:
- `vanilla.txt` — Qwen's text output
- `claude-style.txt` — Qwen + Claude Style's text output
- `claude-native.txt` — Claude Code's text output
- `*_code.py` — Generated Python files for comparison

## Manual Comparison

If you want to compare manually in an interactive session:

```bash
# Without Claude Style
qwen
> Create a Python class...

# With Claude Style
qwen
> /load-core-prompts
> Create the same Python class...
```

Compare the outputs side by side.

## Understanding the Results

| Metric | What it measures | Lower is better? |
|--------|-----------------|-----------------|
| Code lines | Conciseness of generated code | ✅ Yes |
| Explanation words | Verbosity of text output | ✅ Yes |
| Docstrings | Inline documentation | Subjective |

Lower numbers indicate more concise output, which is Claude Code's design philosophy.

## Troubleshooting

### "Claude Code not found"
```bash
# Install Claude Code
npm install -g @anthropic-ai/claude-code
claude login  # authenticate
```

### "jq not found"
```bash
# Ubuntu/Debian
sudo apt install jq

# macOS
brew install jq
```

### Permission errors
The scripts use `--dangerously-skip-permissions` for Claude Code and `-y` for Qwen. If your environment requires interactive permission, run the comparisons manually.
