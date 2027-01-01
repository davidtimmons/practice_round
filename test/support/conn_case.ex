defmodule PracticeRoundWeb.ConnCase do
  @moduledoc """
  Configures ExUnit cases that require a Phoenix connection.

  Each test receives a fresh connection and runs in the Ecto SQL sandbox so
  database changes roll back on exit instead of persisting across tests.
  """

  use ExUnit.CaseTemplate

  using do
    quote do
      # The default endpoint for testing
      @endpoint PracticeRoundWeb.Endpoint

      use PracticeRoundWeb, :verified_routes

      # Import conveniences for testing with connections
      import Plug.Conn
      import Phoenix.ConnTest
      import PracticeRoundWeb.ConnCase
    end
  end

  setup tags do
    PracticeRound.DataCase.setup_sandbox(tags)
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
