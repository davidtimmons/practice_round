defmodule PracticeRound.Repo do
  use Ecto.Repo,
    otp_app: :practice_round,
    adapter: Ecto.Adapters.SQLite3
end
