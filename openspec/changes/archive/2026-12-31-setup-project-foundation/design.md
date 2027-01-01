# Design

## Context

See `proposal.md` for motivation and scope. The repository currently holds documentation, OpenSpec configuration, `.gitignore`, and `.tool-versions` (`elixir 1.20.5-otp-29`, `erlang 29.2.1`, `nodejs 26.15.1`), with no Mix project or frontend assets yet.

Practice Round runs locally on a single developer's machine with zero internet access at runtime, no external services, and deterministic behavior. Every foundational tool choice must support offline execution, isolated and deterministic testing, and future expansion beyond algorithms, JavaScript, and Elixir.

## Goals / Non-Goals

**Goals:**

- Establish a minimal, idiomatic Phoenix LiveView + Ecto SQLite codebase with zero hosted or multi-user overhead.
- Bundle all frontend assets—including CodeMirror 6—into local static files at build time so runtime requires no network calls.
- Standardize local verification commands (`mix test`, `mix test --cover`, `mix precommit`, and `node --test 'test/js/**/*.test.mjs'`) to support TDD and automated style, type, and coverage checks.
- Leave clear boundaries for future feature changes: static curriculum files, SQLite user progress, and OS-subprocess (`Port`) language runners.

**Non-Goals:**

- Defining database schemas, curriculum file formats, or runner IPC protocols (each belongs in its respective feature change)
- Configuring CI pipelines, container builds, or multi-node release packaging

## Architecture Overview

```mermaid
flowchart TD
    Browser["Desktop Browser (Offline)"] <-->|"HTTP / LiveView WebSocket"| Phoenix["Phoenix + LiveView (Bandit)"]
    Phoenix --> Assets["Bundled Static Assets (esbuild, Tailwind, CodeMirror 6)"]
    Phoenix --> Dashboard["LiveDashboard (Dev Only)"]
    Phoenix --> Repo["Ecto Repo (ecto_sqlite3)"]
    Repo --> SQLite["Local SQLite File (User Progress)"]
    Phoenix -.->|"Future Feature"| Content["Static Curriculum Files (Read-Only)"]
    Phoenix -.->|"Future Feature"| Runner["Runner Behaviour (OS Port Subprocesses)"]
    Runner -.-> ElixirProc["elixir subprocess"]
    Runner -.-> NodeProc["node subprocess (Node.js 26.15.1)"]
    Runner -.-> FutureProc["Future optional runtimes"]
```

## Decisions

### 1. Phoenix + LiveView over Bandit (with LiveDashboard in Dev)

- **Decision:** Scaffold the application with `mix phx.new . --app practice_round --database sqlite3 --no-mailer --no-gettext --no-agents-md --no-install`, retaining `phoenix_live_dashboard` (dev routes only), `phoenix_ecto`, and Phoenix 1.8's default offline UI assets (`heroicons` and `daisyui` sparse GitHub dependencies plus vendored `assets/vendor/heroicons.js` and `topbar.js`), while removing `dns_cluster` and `req` before fetching dependencies.
- **Rationale:** Keeps routing, state, and interactive UI tests (`Phoenix.LiveViewTest`) inside Elixir and ExUnit while limiting JavaScript to targeted client hooks. Retaining `phoenix_live_dashboard` aids local inspection of BEAM processes and ETS tables once subprocess runners are introduced, and keeping `heroicons`, `daisyUI`, and `topbar` lets Phoenix 1.8's `core_components.ex` and layouts work offline without modification. Passing `--no-agents-md` preserves `AGENTS.md`; removing `dns_cluster` and `req` before installing dependencies drops unneeded clustering and HTTP packages and keeps them out of `mix.lock` and `deps/`.
- **Alternatives considered:**
  - *Stripping `heroicons`, `daisyUI`, and `topbar` for bare Tailwind:* Slightly fewer asset files, but requires rewriting Phoenix 1.8's generated `core_components.ex` and `app.css` during foundation setup.
  - *Plug + Bandit without Phoenix:* Smaller initial dependency set, but requires building live UI state sync, form plumbing, and UI test helpers manually.
  - *Elixir JSON API + separate JS SPA:* Splits the codebase, build toolchain, and test suite across two stacks for a single-user local app.

### 2. SQLite via Ecto (`ecto_sqlite3`) for User Progress; Static Repository Files for Curriculum

- **Decision:** Configure Ecto with `ecto_sqlite3` for local read/write persistence (`--database sqlite3`), storing dev and test SQLite files under a gitignored `data/` directory (`data/practice_round_dev.db` and `data/practice_round_test.db`), while keeping curated curriculum content in static repository files in future feature changes. Keep SQLite-backed `DataCase` and `ConnCase` tests sequential (`async: false`).
- **Rationale:** SQLite stores all user progress in a single local file with no database server to install or run. Placing local SQLite files under `data/` keeps `.db`, `.db-shm`, and `.db-wal` files out of the repository root and separates mutable runtime data from `priv/` and `tmp/`; `Exqlite.Connection` creates parent directories automatically. Ecto provides ACID transactions for multi-record reset scopes, schema migrations as domains and languages grow, and `Ecto.Adapters.SQL.Sandbox` for isolated ExUnit tests. Because SQLite allows only one active write transaction at a time, `ecto_sqlite3` sandbox tests must run with `async: false` to avoid `SQLITE_BUSY` failures. Keeping read-only curated content in repository files avoids mixing versioned educational content with mutable user state.
- **Alternatives considered:**
  - *Repository root (Phoenix default), `priv/repo/`, or `tmp/`:* Storing database files in the root clutters the top-level directory; `priv/repo/` risks bundling local databases into OTP releases; `tmp/` implies disposable scratch data.
  - *CubDB or built-in `:dets`:* Avoids SQL and NIF compilation, but `:dets` lacks transactions and safe crash recovery, and `CubDB` requires hand-rolled validation, schema evolution, and test isolation.
  - *Plain JSON or ETF files on disk:* Zero dependencies, but requires manual atomic writes, concurrency control, and partial-reset logic.

### 3. Unified OS-Subprocess (`Port`) Model with Node.js 26.15.1

- **Decision:** Establish Node.js `26.15.1` (pinned in `.tool-versions`) as the local JavaScript runtime prerequisite, aligning with a future `Port`-based OS-subprocess model for Elixir, JavaScript, and additional languages.
- **Rationale:** Every language—interpreted or compiled—shares one server-side execution pattern with real production runtimes, deterministic `SIGKILL` timeout enforcement, and OS-level crash isolation so runaway user code cannot bring down the BEAM VM. Future language runtimes can remain optional per machine via local availability detection.
- **Alternatives considered:**
  - *Browser Web Workers for JavaScript:* Splits execution across server (Elixir) and browser (JS), complicates ExUnit integration tests, and does not generalize to future non-browser languages.
  - *Embedded BEAM engine (QuickJS NIF or WASM/WASI):* Eliminates the local Node.js prerequisite, but adds C/Rust NIF build complexity, introduces non-V8 engine differences, shares the host OS process, and still falls back to subprocesses for compiled languages.

### 4. Phoenix Default Asset Pipeline (`esbuild` + `tailwind`) with CodeMirror 6

- **Decision:** Use Phoenix's default `esbuild` and `tailwind` Hex wrappers to compile CSS and JS locally into `priv/static/assets`, with CodeMirror 6 packages—including `@codemirror/lang-javascript` and `@exercism/codemirror-lang-elixir`—declared in `assets/package.json` (`npm`) and bundled offline by `esbuild`. Wire `npm --prefix assets ci` into `mix assets.setup`, and preserve Phoenix 1.8's `esbuild` `NODE_PATH` (`deps/` plus `Mix.Project.build_path()` for LiveView colocated hooks) because `esbuild` resolves `assets/node_modules` automatically from `cd: assets/`.
- **Rationale:** Produces self-contained static assets with zero runtime network requests. CodeMirror 6 is keyboard-accessible, integrates with LiveView through a client hook, and supports modular language packages. Because `@codemirror/language`'s `StreamLanguage` is only a wrapper API and `@codemirror/legacy-modes` has no Elixir mode, `@exercism/codemirror-lang-elixir` (Exercism's actively maintained CodeMirror 6 fork of `livebook-dev`'s `codemirror-lang-elixir`) provides full Lezer-based Elixir syntax support offline. Node.js is already a required project runtime, so `npm` introduces no extra system toolchain.
- **Alternatives considered:**
  - *Upstream `codemirror-lang-elixir` or a custom `StreamLanguage` tokenizer:* Minimal grammar or custom maintenance burden compared to `@exercism/codemirror-lang-elixir`; a custom `StreamLanguage` tokenizer remains the fallback during the coding-workspace feature only if peer dependencies conflict.
  - *Monaco Editor:* Large bundle that requires web-worker wiring in `esbuild` and lacks a first-party Elixir grammar.
  - *Plain `<textarea>`:* Zero npm dependencies, but lacks syntax highlighting, line numbers, and automatic indentation.

### 5. Testing, Coverage, and Static Quality Toolchain

- **Decision:** Combine Elixir 1.20's built-in checks with targeted testing, analysis, and documentation tools:
  - Built-in and testing: `ExUnit`, `Phoenix.LiveViewTest` (`LazyHTML`), `stream_data` (`:test`), `mix format` with `Phoenix.LiveView.HTMLFormatter`, `mix compile --warnings-as-errors` (including the gradual type checker), `mix test --cover`, and scoped Node tests (`node --test 'test/js/**/*.test.mjs'`).
  - Analysis and docs: `credo` (`:dev, :test`, `runtime: false`) with `{Credo.Check.Readability.Specs, include_defp: true}` across `lib/` and `test/` in `.credo.exs`, `dialyxir` (`:dev, :test`, `runtime: false`), and `ex_doc` (`:dev`, `runtime: false`).
  - Configure `def cli` in `mix.exs` with `preferred_envs: [precommit: :test, dialyzer: :test]` and `dialyzer: [plt_add_apps: [:ex_unit]]` so standalone `mix dialyzer` and `mix precommit` share a single project-local PLT under `_build/test/` (while `plt_core_path` stays in `$MIX_HOME` by default) and analyze compiled modules in both `lib/` and `test/support/`.
  - Extend Phoenix 1.8's generated `mix precommit` alias to run `compile --warnings-as-errors`, `deps.unlock --check-unused`, `format --check-formatted`, `credo --strict`, `dialyzer`, `assets.build`, `test`, and `cmd node --test 'test/js/**/*.test.mjs'`.
  - Keep `mix test` fast (coverage opt-in via `mix test --cover`), retaining Mix's 90% coverage threshold (`summary: [threshold: 90]`) while listing generated Phoenix/Ecto infrastructure boilerplate modules in `ignore_modules`.
- **Rationale:** Covers unit, LiveView, property-based (app invariants, ideal-solution oracle verification, Elixir/JS parity), and JS harness testing in one precommit command. Scoping Node's test runner to `test/js/**/*.test.mjs` prevents it from scanning Elixir's `deps/`, `_build/`, `cover/`, or `doc/` directories or executing helper modules. Enabling `Credo.Check.Readability.Specs` (`include_defp: true`) across `lib/` and `test/` enforces `@spec` annotations on public and private functions. Pairing it with `dialyxir` under `MIX_ENV=test` verifies `@spec` accuracy on compiled `.beam` files (`lib/` and `test/support/`) and catches static discrepancies not yet covered by Elixir's compiler; Credo checks only for the presence of `@spec` annotations in `*_test.exs` scripts, because Dialyzer does not analyze `.exs` files.
- **Alternatives considered:**
  - *Skipping `dialyxir` and relying only on Elixir 1.20's built-in type checker:* Avoids PLT build time, but leaves `@spec` annotations unchecked against implementations and misses static checks not yet covered by Elixir compilation.
  - *Real-browser E2E (`phoenix_test` + Playwright or Wallaby):* Deferred until the CodeMirror LiveView hook exists to avoid managing browser binaries before any interactive editor code is written.
  - *`excoveralls`:* Adds terminal line-by-line views and file-glob ignores, but pulls dependencies tailored to hosted CI coverage services.
  - *`sobelow` and JS linters:* Low return for a single-user offline app with minimal custom JavaScript; easy to revisit if JS surface area grows.

## Risks / Trade-offs

- **Native SQLite NIF build (`exqlite`)** -> Requires a local C compiler toolchain (`gcc`/`clang`, `make`) during initial `mix deps.compile`; document toolchain prerequisites clearly and verify compilation during foundation setup.
- **SQLite single-writer sandbox concurrency (`SQLITE_BUSY`)** -> Keep SQLite-backed `DataCase` and `ConnCase` tests sequential (`async: false`), keep WAL mode enabled, and configure `:busy_timeout` in `config/test.exs` if background tasks ever contend on the test repo.
- **Phoenix-generated scaffold modules under `mix credo --strict`** -> Generated files omit `@moduledoc` and `@spec` annotations (including on `@impl` callbacks) and may trip checks such as `AliasOrder` or `core_components.ex` lint rules; fix all `mix credo --strict` findings on generated scaffold files during foundation setup without weakening `.credo.exs`.
- **Dialyzer PLT build time and split environments** -> Map both `precommit` and `dialyzer` to `:test` in `def cli` (`preferred_envs`) with `plt_add_apps: [:ex_unit]` so only one project-local PLT builds under `_build/test/` (core PLT remains cached in `$MIX_HOME`) and subsequent runs stay incremental.
- **CodeMirror 6 peer-dependency drift on `@exercism/codemirror-lang-elixir`** -> Pin compatible versions in `assets/package.json` and `assets/package-lock.json`; if `@exercism/codemirror-lang-elixir` conflicts with current `@codemirror/*` peer versions, omit it during foundation setup and write a custom `StreamLanguage` tokenizer in the coding-workspace feature.
- **Offline asset installation during initial dev setup** -> `mix deps.get`, `mix esbuild.install`, `mix tailwind.install`, and `npm install` require network access once at setup time; once dependencies are cached and assets are built into `priv/static/assets`, the application and test suite run offline.
- **Phoenix generator extras** -> Pass `--no-install` to `mix phx.new` and audit `mix.exs` immediately after scaffolding so `dns_cluster`, `req`, and any other unapproved packages never enter `mix.lock`.
