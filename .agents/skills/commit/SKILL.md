---
name: commit
description: Commits staged Git changes using the project's commit and writing guidelines. Use when the user asks to commit staged changes.
---

# Commit Staged Changes

1. Inspect the staged changes with `git diff --cached`. If nothing is staged, stop and inform the user.
2. Read `AGENTS.md` and draft a commit message that follows its **Git Commits** and **Writing Style Guide** sections.
3. Review the draft: cut any diff narration or file-by-file details, and verify that it meets all length and formatting rules in `AGENTS.md`.
4. Commit the staged changes directly.
