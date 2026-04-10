# Comparison: Claude Code vs Qwen Code + Claude Style

| Feature | Claude Code | Qwen + Claude Style | Qwen Vanilla |
|---------|-------------|--------------------| ---------------|
| **Communication** | Concise, direct, no fluff | Concise, direct, no fluff (~80%) | Verbose, narrates thinking |
| **Read before modify** | Always | Always (~90%) | Sometimes |
| **No feature creep** | Strict | Strict (~70%) | Often adds extras |
| **No premature abstractions** | Yes | Yes (~80%) | Sometimes abstracts |
| **No unnecessary comments** | Minimal | Minimal (~85%) | Comments everything |
| **Security awareness** | Built-in | Guided (~70%) | Basic |
| **Tool usage patterns** | Trained | Adapted (~45%) | Default Qwen |
| **Error handling** | Boundary-only | Boundary-only (~60%) | Defensive everywhere |
| **Git safety** | Strict | Strict (~70%) | Basic |
| **Sub-agent behavior** | Custom system | Context-injected (~50%) | Default Qwen |

## Key Differences

### Communication Style

**Claude Code:**
> "Found the issue. The function doesn't handle null input."

**Qwen + Claude Style:**
> "Found the issue. The function doesn't handle null input."

**Qwen Vanilla:**
> "Let me analyze the code... I see that we're looking at a function that appears to... Based on my analysis, I think the issue might be..."

### Task Approach

**Claude Code:** Makes only the change you asked for.

**Qwen + Claude Style:** Makes only the change you asked for (mostly — occasionally adds related improvements).

**Qwen Vanilla:** Makes the change and also refactors, adds tests, and suggests architecture improvements.

### Code Output

**Claude Code:** No comments unless logic isn't self-evident.

**Qwen + Claude Style:** No comments unless logic isn't self-evident.

**Qwen Vanilla:** Adds explanatory comments for most changes.
