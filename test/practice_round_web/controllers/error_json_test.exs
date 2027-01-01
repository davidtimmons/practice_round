defmodule PracticeRoundWeb.ErrorJSONTest do
  @moduledoc """
  Verifies JSON error rendering in `PracticeRoundWeb.ErrorJSON`.
  """

  use PracticeRoundWeb.ConnCase, async: false

  test "renders 404" do
    assert PracticeRoundWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert PracticeRoundWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
