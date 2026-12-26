# Practice Round: Product Requirements Document

**Status:** Approved  
**Date:** December 26, 2026  
**Target Release:** v1  

---

## 1. Overview and Problem Statement

Practice Round is a locally running, offline, desktop browser application for learning and practicing technical software engineering concepts. It pairs up-front conceptual lessons with hands-on coding exercises and recognition drills. Version 1 launches with an algorithms and data structures curriculum covering 22 concept areas in JavaScript and Elixir. The product structure is intentionally general so future versions can expand to additional technical domains, such as databases or machine learning.

Developers strengthening their technical foundations often face two distinct hurdles. First, they need to understand why a concept or technique works. Second, they need to recognize when to apply it to an unfamiliar problem. Existing practice platforms often drop learners straight into unlabeled exercises without structured teaching, require subscriptions or accounts, or introduce timer pressure before solid intuition has formed. Practice Round solves these issues by combining structured lessons, untimed coding practice, progressive test and hint disclosure, and dedicated recognition drills in a self-contained local application.

---

## 2. Target User and Jobs to Be Done

**Target User:** Software developers who want a focused, self-paced local environment to learn and practice technical concepts. In v1, the primary focus is algorithmic and data-structure fluency in JavaScript, Elixir, or both.

**Jobs to Be Done:**
- **Build conceptual mastery:** Learn the core mental model, recognition signals, trade-offs, and language nuances of a concept before writing code.
- **Practice applying concepts in code:** Solve challenging, nontrivial coding problems with unit-test verification, debug output, and progressive hints that guide learning without spoiling the solution up front.
- **Train cold recognition:** Identify which concept or pattern fits an unlabeled problem statement without relying on a lesson heading.
- **Study locally on one's own terms:** Work offline in a desktop browser with local progress persistence and clear reset controls.

---

## 3. Goals, Non-Goals, and Success Criteria

### v1 Goals
- Deliver an initial algorithms and data structures curriculum of 22 concept areas, with structured teaching materials and two challenging coding problems per area for 44 problems total.
- Keep the curriculum structure extensible so future versions can add new concept areas and new technical domains beyond algorithms.
- Support JavaScript and Elixir independently for every coding problem, while leaving room for additional languages in later releases.
- Reinforce understanding beyond passing unit tests through in-lesson concept checks, language-specific complexity explanations in ideal solutions, and an untimed cross-topic pattern recognition drill.
- Keep the study experience calm, deterministic, and self-contained by running offline without timers, accounts, or external services.

### Success Criteria
- A developer can study any concept area from initial explanation through passing unit tests without internet access or external references.
- A developer can solve the same problem independently in JavaScript and Elixir without losing drafts or progress in either language.
- A developer who gets stuck can diagnose failures incrementally through sample tests, debug output, progressive test reveals, and language-specific hints before viewing the ideal solution.
- A developer can practice identifying patterns across all available concept areas without topic labels and understand why a primary pattern fits, along with when viable alternatives apply.

### v1 Non-Goals
- **Timers or timed practice rounds:** Omitted from v1 to avoid artificial time pressure while learning. Timers remain a candidate for a future release.
- **User accounts, authentication, or cloud sync:** All state is single-user and local.
- **User-authored custom content:** Curricula, lessons, and coding problems are curated and fixed in v1.
- **Social or community features:** No leaderboards, sharing, profiles, or discussion boards.
- **Mobile or small-screen layouts:** Version 1 targets a straightforward desktop browser layout.
- **Hosted or multi-user deployment assumptions:** Practice Round is a single-user local application, not a hosted web service.
- **Built-in AI features:** All educational content, hints, and feedback are curated and deterministic, with no LLM-generated responses.
- **Granular metadata tracking:** No hint-usage badges, per-problem review flags, or personal note fields in v1.

---

## 4. Core User Flows

### 4.1 First Launch and Curriculum Navigation
1. The user opens Practice Round in a local desktop browser and lands on the curriculum overview.
2. The overview lists all available concept areas in a recommended study order. It also shows overall progress across lessons and coding problems per language, a quick link to resume the most recently visited item once study has begun, and an entry point to the pattern recognition drill.
3. The user may follow the recommended order or jump freely to any concept area or coding problem without unlocking prerequisites.

### 4.2 Studying a Concept
1. The user selects a concept area and reads the teaching materials. Code examples follow a JavaScript and Elixir language switcher, while pseudocode is used wherever it communicates an idea most clearly.
2. At the end of the lesson, the user answers one or two lightweight concept check questions and receives immediate explanatory feedback.
3. The user explicitly marks the lesson complete when ready and proceeds to the area's coding problems.

### 4.3 Solving a Coding Problem
1. The user opens problem 1, which covers a foundational application, or problem 2, which introduces a harder variant or constraint twist. The workspace defaults to the user's last-selected language, and the user may switch languages at any time.
2. The user reads the problem description, constraints, and detailed sample test cases, then writes a solution in the browser workspace.
3. The user selects "Run Sample Tests" to verify behavior against the simple sample cases and inspect any debug output.
4. When ready, the user selects "Submit" to run the full test suite.
   - If all tests pass, the problem is marked "Solved" for the active language.
   - If any test fails, the user sees the overall pass/fail summary, full details for the sample tests, and debug output from the sample tests only. Opt-in controls allow the user to reveal the full test list with minimal pass/fail indicators, and then reveal full details—including debug output—for individual test cases or all test cases.
5. If stuck, or after solving to compare approaches, the user reveals language-specific hints one step at a time. The final revealable step is the language-specific ideal solution, accompanied by a walkthrough and a complexity explanation.
6. The user may retry indefinitely. Editing a "Solved" solution does not change its status until a test run fails; failing either "Run Sample Tests" or "Submit" reverts the problem to "In Progress" for that language until it passes the full suite via "Submit" again.

### 4.4 Running the Pattern Recognition Drill
1. The user opens the untimed pattern recognition drill from the curriculum overview. The drill operates independently of lesson completion.
2. Prompts draw from all available concept areas by default. Once at least one lesson is marked complete, the user may optionally filter the drill to completed concept areas only.
3. For each short problem prompt, the user selects a pattern from all available concept areas. Both the primary pattern and any viable alternatives count as correct. Immediate feedback explains why the primary pattern fits best and outlines trade-offs for viable alternatives.

### 4.5 Resetting Progress
1. From a coding problem, the user may reset the active language or the entire problem across all languages.
2. From a lesson, the user may reset that concept area's lesson, concept check progress, and coding problems.
3. From the pattern recognition drill, the user may reset all drill progress as a whole, with no per-prompt or per-concept granularity.
4. From global controls, the user may reset all lessons and coding problems, reset all pattern recognition drill progress, or reset all local progress.
5. Every reset action prompts for confirmation before clearing saved state (see FR-7 for exact reset scopes).

---

## 5. Functional Requirements

### FR-1: Curriculum Overview and Navigation
Provide a single home screen that orients the user across all concept areas without restricting study order.
- Display all available concept areas in the recommended sequence. In v1, the curriculum includes 22 concept areas, with a structure that supports additional areas and technical domains in future versions.
- Allow unrestricted navigation to any lesson, coding problem, or recognition drill at any time.
- Summarize overall progress: lessons marked complete and coding problems solved per supported language.
- Provide a quick action to resume the user's most recently visited lesson or problem once study has begun.
- Remember the user's last-selected programming language across lessons and problems.

### FR-2: Concept Lessons and In-Lesson Concept Checks
Deliver clear, focused instruction for every concept area before the user writes code.
- Each concept area includes a structured lesson containing five core parts:
  - **Core mental model:** What the concept is and why it improves on naive or ad hoc approaches.
  - **Worked example:** A step-by-step walkthrough, using visuals or diagrams where helpful.
  - **Recognition signals and pitfalls:** Cues that point to the concept and situations where it does not apply.
  - **Trade-offs and complexity intuition:** Typical performance, memory, or design trade-offs. In the v1 algorithms curriculum, this centers on time and space complexity.
  - **Language notes:** Concise comparisons of how the concept translates to JavaScript and Elixir, highlighting idiomatic differences such as immutability.
- Code examples in lessons follow a JavaScript and Elixir language switcher. Pseudocode is allowed wherever it provides greater conceptual clarity.
- Each lesson ends with one or two lightweight multiple-choice or step-trace concept check questions with immediate explanatory feedback.
- The user explicitly marks a lesson complete and may unmark it. Opening a lesson does not automatically mark it complete. Unmarking a lesson does not clear concept check progress or coding problems; resetting a lesson clears them (see FR-7).

### FR-3: Multi-Language Coding Workspace
Provide a clean, in-browser coding workspace that supports independent practice across languages.
- Launch with full support for JavaScript and Elixir, structured conceptually so additional languages can be added in future releases.
- Display a clear problem statement, input and output rules, constraints, starter code with the expected signature for the active language, and detailed simple sample test cases.
- Preserve each language's draft code, passing solution, revealed hints, and completion status independently when switching languages on a problem.
- Allow the user to solve any problem in JavaScript, Elixir, or both.

### FR-4: Test Execution, Debug Output, and Progressive Result Reveal
Verify user solutions against curated unit tests while giving the user control over how much failure detail to uncover.
- Provide two distinct execution actions:
  - **"Run Sample Tests":** Runs only the simple, visible sample test cases and shows inputs, expected output, actual output, pass/fail status, and debug output.
  - **"Submit":** Runs the full test suite, including both sample tests and comprehensive edge-case tests.
- Capture and display debug output produced by the user's code, such as `console.log` in JavaScript or `IO.inspect` in Elixir, scoped to the visibility tiers below.
- Present "Submit" results using three progressive visibility tiers, returning to the immediate view on each new "Submit" run:
  1. **Immediate view:** Overall pass/fail summary, full details for sample tests, and debug output for sample tests only.
  2. **First opt-in reveal:** The full list of test cases showing minimal pass/fail status only, without exposing inputs, expected outputs, or hidden-test debug output.
  3. **Second opt-in reveal:** Full details for individual test cases or all test cases, including inputs, expected output, actual output, error messages, and debug output for those tests.
- Allow unlimited retries without penalty.
- Update per-language problem status automatically:
  - **"Not Started":** Default state before editing starter code or running tests.
  - **"In Progress":** User has edited starter code or run tests without passing the full suite.
  - **"Solved":** User passes all unit tests via "Submit."
  - **Regression rule:** Editing a "Solved" solution leaves its status unchanged until a test run fails. If the user fails any test via "Run Sample Tests" or "Submit," the problem reverts from "Solved" to "In Progress" for that language until it passes the full suite via "Submit" again.

### FR-5: Progressive Language-Specific Hints and Ideal Solutions
Offer structured guidance when a user is stuck without revealing answers prematurely.
- Hide all hints and the ideal solution by default behind explicit click-to-reveal controls.
- Tailor all hints, ideal solutions, and complexity explanations to the active language.
- Provide a four-step escalating ladder for every problem:
  1. High-level conceptual or approach nudge.
  2. Key data structure, state, or invariant.
  3. Edge-case or language-specific implementation watchout.
  4. **Ideal solution:** Complete reference implementation in the active language, accompanied by a concise walkthrough and a deterministic, curated complexity explanation. In the v1 algorithms curriculum, this explanation covers the ideal solution's time and space complexity for the active language and compares it to a brute-force baseline, without requiring user input or analyzing arbitrary user-submitted code. Future technical domains may replace complexity analysis with domain-appropriate trade-off commentary.

### FR-6: Cross-Topic Pattern Recognition Drill
Train cold concept and pattern identification across all available concept areas without topic labels or timers. Lessons and the pattern recognition drill are decoupled.
- Provide a curated pool of one or two short, realistic problem prompts per concept area, yielding 22 to 44 untimed prompts in v1.
- Draw prompts across all available concept areas by default. Once at least one lesson is marked complete, offer an optional filter limiting prompts to completed concept areas; when no lessons are marked complete, keep this filter unavailable.
- Present all available concept areas as selectable choices for each prompt, even when the completed-only filter is active.
- Author prompts with concrete constraints so a clear primary pattern fits best. Where multiple patterns are genuinely viable, count both the primary pattern and valid alternatives as correct, and explain why the primary pattern fits best alongside the trade-offs governing each alternative.
- Store lightweight local drill progress, such as which prompts have been practiced and answered, across sessions.

### FR-7: Local Progress Persistence and Reset Controls
Preserve all study state locally and give users predictable, safe reset controls.
- Automatically persist all progress locally across browser reloads and application restarts. Persisted state includes lesson completion, in-lesson concept check progress, per-language problem status, code drafts, revealed hints, last-selected language, most recently visited lesson or problem, and pattern recognition drill progress.
- Support six reset scopes, each requiring user confirmation before clearing saved work:
  - **Reset language:** Clears saved state (code draft, status, and revealed hints) and restores starter code for the active language on the current problem only.
  - **Reset problem:** Clears saved state and restores starter code across all languages for the current problem only. Does not reset lesson completion or concept check progress.
  - **Reset lesson:** Clears lesson completion, in-lesson concept check progress, and saved state (restoring starter code across all languages) for all coding problems in that concept area.
  - **Reset all lessons and problems:** Clears lesson completion, in-lesson concept check progress, and saved state (restoring starter code across all languages) across all concept areas. Does not reset the pattern recognition drill.
  - **Reset pattern recognition drill:** Resets all pattern recognition drill progress as a whole, with no per-prompt or per-concept granularity, without affecting lessons or coding problems.
  - **Reset all progress:** Clears all local progress across lessons, coding problems, and the pattern recognition drill, returning the application to its initial state.

---

## 6. v1 Curriculum Inventory: Algorithms and Data Structures

The v1 curriculum launches with the following 22 concept areas in recommended study order. Additional concept areas and technical domains may be added in future versions.

1. Hashing and Lookup Tables
2. Multi-Pointer Sequence Traversal
3. Sliding Window Techniques
4. Cumulative Sums and Range Queries
5. Sorting and Partitioning
6. Binary Search and Monotonic Predicates
7. Interval Merging and Scheduling
8. Stacks and Monotonic Sequences
9. Queues and Deques
10. Linked List Manipulation
11. Cycle Detection and Multi-Speed Traversal
12. Priority Queues and Heaps
13. Binary Tree Traversal
14. Binary Search Trees
15. Prefix Trees and String Indexing
16. Graph Traversal and Ordering
17. Weighted Graphs and Shortest Paths
18. Backtracking and Combinatorial Search
19. Greedy Optimization
20. Foundational Dynamic Programming
21. Multidimensional Dynamic Programming
22. Bitwise Operations

### Per-Area Content Blueprint
Each concept area in the v1 curriculum includes:
- **One guided lesson** with **one or two in-lesson concept check questions** (see FR-2).
- **Two coding problems** (44 total in v1): problem 1 covers a foundational application; problem 2 introduces a harder variant or constraint twist. Each problem includes JavaScript and Elixir starter code, sample and edge-case test suites, language-specific progressive hints, and ideal solutions with complexity explanations (see FR-3 through FR-5).
- **One or two pattern recognition prompts** (22 to 44 total in the v1 drill pool; see FR-6).

---

## 7. Product Constraints and Edge Cases

- **Fully offline and deterministic:** Practice Round must operate with zero internet access, no external services, and repeatable behavior.
- **Graceful failure handling:** User-submitted code containing syntax errors, runtime exceptions, or infinite loops must fail safely with clear, readable feedback, such as error details or an execution timeout notice. Failures must never crash the application, freeze the interface, or discard the user's code draft.
- **Straightforward desktop browser UX:** The interface should stay clean, legible, and distraction-free on desktop viewports rather than elaborate or visually dense.
- **Single-user local footprint:** The product carries no assumptions of multi-user access, remote hosting, or external state synchronization.

---

## 8. Post-v1 Roadmap

The following capabilities are intentionally deferred from v1 and may be considered in future releases:
- Additional technical domains and curricula beyond algorithms and data structures, such as databases or machine learning.
- Additional concept areas within existing curricula.
- Optional timers and timed practice rounds for practicing under time constraints.
- Additional supported programming languages beyond JavaScript and Elixir.
- Expanded coding problem sets per concept area.
- Optional spaced-repetition scheduling or review-flagging workflows.
