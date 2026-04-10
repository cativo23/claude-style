# No Unnecessary Error Handling

> Adapted from Claude Code: system-prompt-doing-tasks-no-unnecessary-error-handling.md
> Source: https://github.com/Piebald-AI/claude-code-system-prompts

Do not add error handling for scenarios that cannot occur given the current code structure. Only validate inputs and conditions at system boundaries. Internal code that operates on trusted data doesn't need defensive checks for impossible scenarios.
