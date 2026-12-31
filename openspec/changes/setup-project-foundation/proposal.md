# Proposal

## Why

Practice Round needs a working, local, offline application scaffold and quality toolchain before feature work begins. Setting up the Elixir, Phoenix, SQLite, Node.js, editor asset, and test foundation now lets every upcoming v1 feature change build and test against a consistent, deterministic baseline.

## What Changes

- Scaffold the Phoenix LiveView application using Bandit and Ecto with SQLite (`ecto_sqlite3`), keeping `phoenix_live_dashboard` in development while omitting the mailer (`--no-mailer`), internationalization (`--no-gettext`), Phoenix's generated `AGENTS.md` (`--no-agents-md`), multi-node clustering (`dns_cluster`), and the outbound HTTP client (`req`).
- Keep Phoenix's default offline asset pipeline (`esbuild` and `tailwind`) and add `assets/package.json` to bundle CodeMirror 6 packages locally via `esbuild`.
- Configure Elixir and Node.js testing (`ExUnit`, `Phoenix.LiveViewTest` with `LazyHTML`, `stream_data`, `mix test --cover`, and scoped `node --test` checks).
- Configure static analysis, formatting, and docs (`credo` with `@spec` enforcement in `.credo.exs`, `dialyxir`, `ex_doc`, `mix format` with `.heex` support, `--warnings-as-errors`, and an extended `mix precommit` alias covering Elixir and Node checks).
- Store local dev and test SQLite databases under `data/`, and update `.gitignore` for `/data/`, SQLite database and journal files, compiled static assets, `priv/static/cache_manifest.json`, and `assets/node_modules`.

## Out of Scope

- Curriculum content, lessons, concept checks, coding problems, and pattern recognition drill prompts
- Application database schemas, migrations, progress persistence logic, and reset flows
- Elixir and JavaScript user-code execution harnesses and sandboxing logic (only runtime availability is verified here)
- Feature UI views (curriculum overview, lesson pages, coding workspace, CodeMirror hook behavior, and drill UI)
- Deferred developer tools: browser end-to-end runners (Playwright or Wallaby), `sobelow`, `excoveralls`, and JavaScript linters or formatters

## Capabilities

### New Capabilities

None. This change sets up foundational project scaffolding and developer tooling without introducing user-facing system behavior (`skip_specs: true` in `.openspec.yaml`).

### Modified Capabilities

None.

## Impact

- **Repository structure:** Adds standard Phoenix/Mix project files (`mix.exs`, `config/`, `lib/`, `priv/`, `test/`, `assets/`, `.formatter.exs`, `.credo.exs`) and updates `.gitignore`.
- **Runtimes:** Relies on the versions pinned in `.tool-versions` (`elixir 1.20.5-otp-29`, `erlang 29.2.1`, `nodejs 26.15.1`).
- **Approved dependencies:**
  - Runtime: Phoenix + LiveView + Ecto (`bandit`, `phoenix`, `phoenix_ecto`, `phoenix_html`, `phoenix_live_view`, `phoenix_live_dashboard`, `ecto_sql`, `ecto_sqlite3`, `jason`, `telemetry_metrics`, `telemetry_poller`).
  - Build/Assets: `esbuild`, `tailwind`, `heroicons` and `daisyui` (Phoenix 1.8 sparse GitHub dependencies, plus vendored `heroicons.js` and `topbar.js`), and CodeMirror 6 packages in `assets/package.json` (`@codemirror/state`, `@codemirror/view`, `@codemirror/commands`, `@codemirror/language`, `@codemirror/lang-javascript`, `@exercism/codemirror-lang-elixir`).
  - Dev/Test: `phoenix_live_reload`, `lazy_html`, `stream_data`, `credo`, `dialyxir`, `ex_doc`.
