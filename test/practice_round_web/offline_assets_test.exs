defmodule PracticeRoundWeb.OfflineAssetsTest do
  @moduledoc """
  Verifies that rendered pages and compiled stylesheets reference only local assets.
  """

  use PracticeRoundWeb.ConnCase, async: false

  describe "root page asset tags" do
    test "reference only local URLs", %{conn: conn} do
      conn = get(conn, ~p"/")
      document = conn |> html_response(200) |> LazyHTML.from_document()

      asset_selectors = [
        {"script[src]", "src"},
        {"link[href]", "href"},
        {"img[src]", "src"},
        {"source[src]", "src"}
      ]

      asset_urls =
        Enum.flat_map(asset_selectors, fn {selector, attribute} ->
          document
          |> LazyHTML.query(selector)
          |> LazyHTML.attribute(attribute)
        end)

      assert "/assets/css/app.css" in asset_urls
      assert "/assets/js/app.js" in asset_urls

      for url <- asset_urls do
        refute url =~ ~r|^\s*(?:https?:)?//|i,
               "expected local asset URL, got external URL: #{inspect(url)}"
      end
    end
  end

  describe "compiled stylesheet" do
    test "contains no external URLs or @import references" do
      css_path = Application.app_dir(:practice_round, "priv/static/assets/css/app.css")

      assert File.regular?(css_path),
             "expected compiled stylesheet at #{css_path}; run `mix assets.build` first"

      css = File.read!(css_path)
      assert String.trim(css) != ""
      refute css =~ ~r|url\(\s*['"]?(?:https?:)?//|i
      refute css =~ ~r/@import\b/i
    end
  end
end
