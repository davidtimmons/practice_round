# Working on Practice Round

## Writing Style Guide

- Write for an audience of technically savvy developers who have little time to study densely packed details; they will instead look at the source code when necessary.
- Follow _The Chicago Manual of Style_ (CMOS) for all writing.
- Follow these guidelines from _The Elements of Style_ for all writing:
  - **Omit needless words**. Clearer phrasing is often more concise.
  - **Do not overwrite**. Longer prose is less likely to be read.
  - **Do not overstate**. Anything written must either be a proven fact or qualified as speculation.
  - **Do not inject opinion**. Describe a matter factually rather than recording a subjective viewpoint.
  - **Avoid fancy words**. Prefer simpler vocabulary when it communicates an idea just as effectively as a more precise but difficult word.
  - **Be clear**. Communication clarity should be the top priority in all prose.
  - **Do not take shortcuts at the cost of clarity**. Brevity and simplicity are always secondary concerns to clarity.

### Code Documentation

- Begin module and function documentation with a present-tense, third-person singular verb (e.g., _Validates_, _Formats_).
- Module documentation must include the broad purpose and rationale of that module, never low-level details that are best explained at the function level.
- Function documentation must never restate what the module documentation already explains.
- Document every function, even briefly for simple functions.

## Code Style Guide

- Follow the [Elixir Style Guide](docs/style_guides/elixir.md) when writing or editing Elixir code.

### Testing

- Follow Test-Driven Development practices; write a failing (red) test first, then the minimal code to make it pass (green), and then refactor while keeping all tests green.
- Write each test group and test case description so that their concatenation reads as a coherent sentence.
- Only add a test helper when it meets all of the following criteria:
  1. The test framework does not have a broadly equivalent feature.
  2. The helper will be used more than once.
  3. The helper will improve test clarity by removing extraneous setup or invocation.
- Place local helpers at the end of the test file, not co-located with the test.

## Git Commits

- Follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) format when creating a new commit.
  - Include a commit body explaining the high-level purpose and rationale of the change.
  - In the commit body, omit file-by-file summaries and low-level details already visible in the diff.
  - For breaking changes, append `!` after the type/scope and include a `BREAKING CHANGE:` footer describing what breaks.
- Limit commit titles to 50 characters.
- Wrap commit body lines at 72 characters.
- Do not create merge commits; instead, rebase branches when needed.
