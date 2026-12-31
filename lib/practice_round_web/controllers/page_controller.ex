defmodule PracticeRoundWeb.PageController do
  use PracticeRoundWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
