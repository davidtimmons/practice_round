defmodule PracticeRound.Repo do
  @moduledoc """
  Manages local SQLite persistence through Ecto.
  """

  use Ecto.Repo,
    otp_app: :practice_round,
    adapter: Ecto.Adapters.SQLite3
end
