# What to Expect

Realistic expectations for Claude Style.

## What You'll Notice Immediately

### ✅ Communication Style (~80%)
- Shorter, more direct responses
- No unnecessary narration of internal thinking
- One-to-two sentence summaries at the end of turns
- No multi-paragraph comments in code
- No planning documents unless you ask

### ✅ Task Approach (~70%)
- Reads files before suggesting changes
- Only changes what you asked for — no feature creep
- No premature abstractions or "while we're at it" improvements
- No unnecessary error handling for impossible scenarios

### ✅ Code Quality (~70%)
- Security-conscious output
- No compatibility hacks or deprecated wrappers
- Deletes unused code instead of commenting it out
- Respects your existing code style

## What You Won't Notice

### ❌ Tool Behavior Differences
- Qwen's tools work differently from Claude's
- Tool invocation order may differ
- Error handling patterns are Qwen-specific

### ❌ Deep Behavioral Traits
- Risk assessment patterns depend on the model
- Refusal patterns are model-specific
- Meta-cognition (knowing when it doesn't know) is trained

### ❌ Identical "Feel"
- If you're a heavy Claude user, you'll notice differences
- The "texture" of reasoning is model-dependent
- Edge case handling will differ

## The Numbers

| Dimension | Similarity to Claude |
|-----------|---------------------|
| Communication/Style | ~80% |
| Task Rules | ~70% |
| Reasoning Patterns | ~65% |
| Tool Usage | ~45% |
| Deep Behavior | ~35% |
| **Overall** | **~60%** |

## Who This Is For

- ✅ You used Claude Code and migrated to Qwen
- ✅ You want more concise, direct code assistance
- ✅ You value "read before modify" discipline
- ✅ You don't want feature creep in suggestions

## Who This Is NOT For

- ❌ You need a perfect Claude clone
- ❌ You need identical tool-calling behavior
- ❌ You need Claude's safety/refusal patterns

## The Bottom Line

**Think of this as "Claude's style guide for Qwen"** — not "Qwen becomes Claude." You'll get Claude's approach to communication and task management, running on Qwen's capabilities and model.
