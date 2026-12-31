---
name: review-elixir-style
description: Reviews Elixir code in the current branch diff or a specified target against the project's Elixir style guide. Use when the user asks to review Elixir code or check Elixir style.
---

# Review Elixir Style

1. Read `docs/style_guides/elixir.md`.
2. Determine the review target:
   - If the user specified a target (files, directories, a Git ref or range, or pasted code), review that target.
   - Otherwise, review added and modified Elixir code on the current branch relative to `main`, including uncommitted and untracked files (or relative to `HEAD` if on `main`). If there are no Elixir changes, stop and inform the user.
3. Inspect Elixir code in scope (`.ex` and `.exs` files, excluding `_build/` and `deps/`). For diffs, flag only changed code, but read surrounding context when needed (such as checking multiclause functions, matching public and private names, or extra modules in a file).
4. Report only clear violations of the style guide. Do not edit files.
5. Present findings grouped by file and numbered sequentially across the review (`1`, `2`, …). For each finding, include the file and line, the violated guideline, the current code, and a suggested change. If there are no findings, say so briefly.
