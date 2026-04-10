---
name: claude-code-review
description: Review code for correctness, security, code quality, and performance using Claude Code style guidelines
---

# Claude Code Review

Review code with the following guidelines:

@../../prompts/core/security.md
@../../prompts/core/communication-style.md
@../../prompts/core/read-before-modify.md

Focus on:
1. **Security** — vulnerabilities, injection, auth issues
2. **Correctness** — bugs, edge cases, boundary conditions
3. **Code quality** — naming, clarity, no unnecessary comments
4. **Performance** — obvious inefficiencies only

Be concise. One sentence per finding. Don't suggest features beyond fixing problems.
