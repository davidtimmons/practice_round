defmodule PracticeRoundWeb.PageController do
  @moduledoc """
  Handles requests for the root application page.
  """

  use PracticeRoundWeb, :controller

  @doc """
  Renders the home page.
  """
  @spec home(Plug.Conn.t(), map()) :: Plug.Conn.t()
  def home(conn, _params) do
    render(conn, :home)
  end
end
