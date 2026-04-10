---
name: claude-refactor
description: Refactor code without premature abstractions, following Claude's principles
---

# Claude Refactor

Refactor code with the following guidelines:

@../../prompts/core/read-before-modify.md
@../../prompts/core/no-premature-abstractions.md
@../../prompts/core/no-unnecessary-additions.md
@../../prompts/core/communication-style.md
@../../prompts/core/minimize-file-creation.md

Rules:
- Read code before changing it
- No abstractions for one-time needs
- No features beyond what's asked
- No unnecessary error handling
- Only change what needs to change
- Preserve existing style and formatting
