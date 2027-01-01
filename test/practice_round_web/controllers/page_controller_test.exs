defmodule PracticeRoundWeb.PageControllerTest do
  @moduledoc """
  Verifies HTTP responses for `PracticeRoundWeb.PageController`.
  """

  use PracticeRoundWeb.ConnCase, async: false

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Peace of mind from prototype to production"
  end
end
