# Tasks

## 1. Phoenix and SQLite Application Scaffold (`[scaffold]`)

*Prerequisites: None.*

- [x] 1.1 [scaffold] Verify local runtimes (`elixir -v`, `erl -noshell -eval '{ok, V} = file:read_file(filename:join([code:root_dir(), "releases", erlang:system_info(otp_release), "OTP_VERSION"])), io:fwrite("~s~n", [string:trim(V)]), halt().'`, and `node -v`) match `.tool-versions` (`1.20.5-otp-29`, `29.2.1`, and `26.15.1`), and confirm `npm -v` and `mix phx.new -v` succeed.
- [x] 1.2 [scaffold] Generate the Phoenix LiveView + SQLite project (`mix phx.new . --app practice_round --database sqlite3 --no-mailer --no-gettext --no-agents-md --no-install`), preserving existing repository files (`README.md`, `AGENTS.md`, `LICENSE`, `.tool-versions`, existing `.gitignore` entries `.elixir_ls/` and `/tmp/`, `docs/`, `openspec/`), and verify `mix.exs`, `config/`, `lib/`, `priv/`, `test/`, and `assets/` are created.
- [x] 1.3 [scaffold] Remove `dns_cluster`, `req`, and any other unapproved generator-added dependencies from `mix.exs`, `config/`, and `lib/practice_round/application.ex` while retaining `phoenix_ecto`, `phoenix_live_dashboard` (dev routes only), `heroicons` and `daisyui` sparse GitHub dependencies, and vendored `heroicons.js` and `topbar.js`; then run `mix deps.get && mix deps.compile` and verify there are no compiler warnings.
- [x] 1.4 [scaffold] Update `.gitignore` to ignore `/data/`, local SQLite database and journal files (`*.db`, `*.db-shm`, `*.db-wal`, `*.db-journal`, `*.db-*`), compiled assets (`priv/static/assets/`, `priv/static/cache_manifest.json`), and `assets/node_modules/`, and verify `git status --ignored` classifies them as ignored.
- [x] 1.5 [scaffold] Configure `config/dev.exs` and `config/test.exs` to store SQLite databases under `data/` (`data/practice_round_dev.db` and `data/practice_round_test.db`), run `mix ecto.create` and `mix test` to verify both databases initialize under `data/` and the test suite passes (with SQLite sandbox cases using `async: false`), and run `mix phx.routes` to confirm `/dev/dashboard` is mounted.

## 2. Offline Asset Pipeline and CodeMirror 6 (`[assets]`)

*Prerequisites: Group 1 (`[scaffold]`). Independent of Groups 3 and 4. Include `@moduledoc` and `@spec` on any new Elixir test modules and helper functions according to the project's documentation and Credo rules.*

- [x] 2.1 [assets] Create `assets/package.json` with CodeMirror 6 packages (`@codemirror/state`, `@codemirror/view`, `@codemirror/commands`, `@codemirror/language`, `@codemirror/lang-javascript`, and `@exercism/codemirror-lang-elixir`), run `npm --prefix assets install`, and verify `assets/package-lock.json` is written with no peer-dependency errors. If `@exercism/codemirror-lang-elixir` conflicts with peer dependencies, omit it and record a follow-up note to write a custom `StreamLanguage` tokenizer in the workspace feature.
- [x] 2.2 [assets] Run `mix assets.setup`, confirm `config/config.exs` preserves Phoenix 1.8's `esbuild` `NODE_PATH` (`deps/` plus `Mix.Project.build_path()` while resolving `assets/node_modules` from `cd: assets/`), add a minimal CodeMirror import sanity check in `assets/js/`, and verify `mix assets.build` compiles JS and CSS into `priv/static/assets/` with zero errors.
- [x] 2.3 [assets] Audit templates and stylesheets under `lib/practice_round_web/` and `assets/css/` to remove any external CDN URLs, remote fonts, or remote scripts, and add a `ConnCase` test (`async: false`) using `LazyHTML` to verify that asset-loading tags (`<script src>`, `<link href>`, `<img src>`, and `<source src>`) on the root page contain no `http://` or `https://` URLs and that compiled `priv/static/assets/css/app.css` contains no external `url(http...)` or `@import` references (`mix test` passes).

## 3. Elixir Testing, Coverage, and Quality Tooling (`[quality]`)

*Prerequisites: Group 1 (`[scaffold]`). Independent of Groups 2 and 4.*

- [x] 3.1 [quality] Add `stream_data` (`only: :test`), `credo` (`only: [:dev, :test], runtime: false`), `dialyxir` (`only: [:dev, :test], runtime: false`), and `ex_doc` (`only: :dev, runtime: false`) to `mix.exs`, run `mix deps.get`, and add a minimal `ExUnitProperties` test verifying deterministic property-based execution under `mix test`.
- [x] 3.2 [quality] Generate `.credo.exs` enabling `{Credo.Check.Readability.Specs, include_defp: true}` across both `lib/` and `test/`, resolve all `mix credo --strict` findings on generated scaffold files (including `@moduledoc`, `@spec` on `def`, `defp`, and `@impl` callbacks, and formatting and alias rules), and verify `mix credo --strict` exits with status 0.
- [x] 3.3 [quality] Configure `def cli` in `mix.exs` with `preferred_envs: [precommit: :test, dialyzer: :test]`, configure `dialyzer: [plt_add_apps: [:ex_unit]]` (single project-local PLT under `_build/test/`, core PLT in `$MIX_HOME`), configure `test_coverage` (`summary: [threshold: 90]` with generated Phoenix/Ecto boilerplate modules in `ignore_modules`), and add `ExDoc` project metadata; verify `mix dialyzer`, `mix docs`, and `mix test --cover` each succeed (generating `/cover/` and `/doc/` locally).
- [x] 3.4 [quality] Verify `.formatter.exs` includes `Phoenix.LiveView.HTMLFormatter` for `.heex` files and verify `mix format --check-formatted` and `mix compile --warnings-as-errors` exit with status 0.

## 4. Node.js Runtime and Subprocess Verification (`[runtime]`)

*Prerequisites: Group 1 (`[scaffold]`). Independent of Groups 2 and 3. Include `@moduledoc` and `@spec` on any new Elixir test modules and helper functions according to the project's documentation and Credo rules.*

- [x] 4.1 [runtime] Add `test/js/runtime_smoke.test.mjs` using Node's built-in test runner and verify `node --test 'test/js/**/*.test.mjs'` passes offline under Node.js `26.15.1`.
- [x] 4.2 [runtime] Add an ExUnit smoke test using `Port.open({:spawn_executable, System.find_executable(...)}, ...)` to verify Elixir can spawn both `elixir` and `node` as local OS subprocesses and capture deterministic stdout (`mix test` passes).

## 5. End-to-End Foundation Verification (`[integration]`)

*Prerequisites: Groups 1, 2, 3, and 4.*

- [x] 5.1 [integration] Extend `mix.exs` aliases so `assets.setup` includes `cmd npm --prefix assets ci` and Phoenix 1.8's `precommit` alias runs `compile --warnings-as-errors`, `deps.unlock --check-unused`, `format --check-formatted`, `credo --strict`, `dialyzer`, `assets.build`, `test`, and `cmd node --test 'test/js/**/*.test.mjs'`. Then run `mix precommit`, `mix test --cover`, `mix docs`, and `mix assets.build`, and verify every command exits with status 0 and produces no compiler warnings.
- [x] 5.2 [integration] Start the application locally (`mix phx.server`) and verify the root page and `/dev/dashboard` load without browser console or server errors and make no external network requests.
- [x] 5.3 [integration] Document local prerequisites (including a C compiler toolchain for `exqlite`), setup steps, and verification commands in `README.md`, and verify every documented command runs as written.
