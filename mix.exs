defmodule PracticeRound.MixProject do
  use Mix.Project

  @doc """
  Returns the Mix project configuration.
  """
  @spec project() :: keyword()
  def project do
    [
      app: :practice_round,
      name: "Practice Round",
      version: "0.1.0",
      elixir: "~> 1.20",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      compilers: [:phoenix_live_view] ++ Mix.compilers(),
      listeners: [Phoenix.CodeReloader],
      dialyzer: [plt_add_apps: [:ex_unit]],
      docs: [
        main: "readme",
        extras: ["README.md"]
      ],
      test_coverage: [
        summary: [threshold: 90],
        ignore_modules: [
          PracticeRound.Application,
          PracticeRound.DataCase,
          PracticeRound.Repo,
          PracticeRoundWeb,
          PracticeRoundWeb.ConnCase,
          PracticeRoundWeb.CoreComponents,
          PracticeRoundWeb.Endpoint,
          PracticeRoundWeb.ErrorHTML,
          PracticeRoundWeb.Layouts,
          PracticeRoundWeb.PageHTML,
          PracticeRoundWeb.Router,
          PracticeRoundWeb.Telemetry
        ]
      ]
    ]
  end

  @doc """
  Returns the OTP application configuration.
  """
  @spec application() :: keyword()
  def application do
    [
      mod: {PracticeRound.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  @doc """
  Returns the Mix CLI configuration, including preferred environments.
  """
  @spec cli() :: keyword()
  def cli do
    [
      preferred_envs: [precommit: :test, dialyzer: :test]
    ]
  end

  # Specifies which paths to compile per environment.
  @spec elixirc_paths(atom()) :: [String.t()]
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  @spec deps() :: [tuple()]
  defp deps do
    [
      {:bandit, "~> 1.5"},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:daisyui,
       github: "saadeghi/daisyui",
       tag: "v5.5.20",
       sparse: "packages/bundle",
       app: false,
       compile: false,
       depth: 1},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ecto_sql, "~> 3.13"},
      {:ecto_sqlite3, ">= 0.0.0"},
      {:esbuild, "~> 0.10", runtime: Mix.env() == :dev},
      {:ex_doc, "~> 0.37", only: :dev, runtime: false},
      {:ex_slop, "~> 0.4", only: [:dev, :test], runtime: false},
      {:heroicons,
       github: "tailwindlabs/heroicons",
       tag: "v2.2.0",
       sparse: "optimized",
       app: false,
       compile: false,
       depth: 1},
      {:jason, "~> 1.2"},
      {:lazy_html, ">= 0.1.0", only: :test},
      {:phoenix_ecto, "~> 4.5"},
      {:phoenix_html, "~> 4.1"},
      {:phoenix_live_dashboard, "~> 0.8.3"},
      {:phoenix_live_reload, "~> 1.2", only: :dev},
      {:phoenix_live_view, "~> 1.2.0"},
      {:phoenix, "~> 1.8.19"},
      {:stream_data, "~> 1.0", only: :test},
      {:tailwind, "~> 0.5", runtime: Mix.env() == :dev},
      {:telemetry_metrics, "~> 1.0"},
      {:telemetry_poller, "~> 1.0"}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  @spec aliases() :: keyword()
  defp aliases do
    [
      "assets.build": ["compile", "tailwind practice_round", "esbuild practice_round"],
      "assets.deploy": [
        "tailwind practice_round --minify",
        "esbuild practice_round --minify",
        "phx.digest"
      ],
      "assets.setup": [
        "tailwind.install --if-missing",
        "esbuild.install --if-missing",
        "cmd npm --prefix assets ci"
      ],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      precommit: [
        "compile --warnings-as-errors",
        "deps.unlock --check-unused",
        "format --check-formatted",
        "credo --strict",
        "dialyzer",
        "assets.build",
        "test",
        "cmd node --test 'test/js/**/*.test.mjs'"
      ],
      setup: ["deps.get", "ecto.setup", "assets.setup", "assets.build"],
      test: ["ecto.create --quiet", "ecto.migrate --quiet", "test"]
    ]
  end
end
