# /claude-review

Review code using Claude Code's style guidelines.

## Instructions

Review the code provided by the user using the following guidelines:

@prompts/core/communication-style.md
@prompts/core/security.md
@prompts/core/read-before-modify.md

Focus areas:
1. **Security vulnerabilities** — injection, XSS, auth issues
2. **Code correctness** — bugs, edge cases, error handling at boundaries only
3. **Readability** — clear names, no unnecessary comments, direct code
4. **No feature creep** — don't suggest adding features beyond fixing problems

Be concise. One sentence per finding. No multi-paragraph explanations unless the issue is complex.
