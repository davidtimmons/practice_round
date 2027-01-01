# Practice Round

Practice Round is a local, single-user, offline Phoenix LiveView and SQLite application for learning and practicing software engineering concepts.

## Setup

From the repository root, run:

```sh
asdf install
mix setup
```

These commands install the required runtimes and dependencies, set up the SQLite database, and build assets. Initial setup requires network access; afterward, the application and tests run offline.

## Running Locally

Start the Phoenix server:

```sh
mix phx.server
```

Open `http://localhost:4000` in a browser. In development, Phoenix LiveDashboard is available at `http://localhost:4000/dev/dashboard`.

## Verification

Run all precommit checks:

```sh
mix precommit
```

This command compiles the project, checks dependencies and formatting, builds assets, and runs static analysis and tests.

Run individual commands:

```sh
mix test
mix test --cover
node --test 'test/js/**/*.test.mjs'
mix format --check-formatted
mix credo --strict
mix dialyzer
mix docs
mix assets.build
```
