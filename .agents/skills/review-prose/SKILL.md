---
name: review-prose
description: Reviews prose in the current branch diff or a specified target against the project's writing style guide. Use when the user asks to review writing, documentation, or prose.
---

# Review Prose

1. Read the **Writing Style Guide** section of `AGENTS.md`.
2. Determine the review target:
   - If the user specified a target (files, directories, a Git ref or range, or pasted text), review that target.
   - Otherwise, review added and modified prose on the current branch relative to `main`, including uncommitted and untracked files (or relative to `HEAD` if on `main`). If there are no changes, stop and inform the user.
3. Inspect prose in scope: Markdown and other documentation files, `@moduledoc`, `@doc`, comments, and user-facing strings (e.g., UI or CLI copy and error messages). For diffs, flag only changed prose, but read surrounding context when needed (such as checking `@doc` against `@moduledoc`).
4. Report only clear violations of the style guide. Do not edit files.
5. Present findings grouped by file and numbered sequentially across the review (`1`, `2`, …). For each finding, include the file and line, the violated guideline, the current wording, and a suggested revision. If there are no findings, say so briefly.
