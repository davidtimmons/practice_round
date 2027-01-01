defmodule PracticeRound.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  @spec start(Application.start_type(), term()) :: {:ok, pid()} | {:error, term()}
  def start(_type, _args) do
    children = [
      PracticeRoundWeb.Telemetry,
      PracticeRound.Repo,
      {Ecto.Migrator,
       repos: Application.fetch_env!(:practice_round, :ecto_repos), skip: skip_migrations?()},
      {Phoenix.PubSub, name: PracticeRound.PubSub},
      # Start a worker by calling: PracticeRound.Worker.start_link(arg)
      # {PracticeRound.Worker, arg},
      # Start to serve requests, typically the last entry
      PracticeRoundWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: PracticeRound.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  @spec config_change(keyword(), keyword(), [atom()]) :: :ok
  def config_change(changed, _new, removed) do
    PracticeRoundWeb.Endpoint.config_change(changed, removed)
    :ok
  end

  # Returns whether SQLite migrations should be skipped at boot.
  @spec skip_migrations?() :: boolean()
  defp skip_migrations? do
    # By default, sqlite migrations are run when using a release
    System.get_env("RELEASE_NAME") == nil
  end
end
