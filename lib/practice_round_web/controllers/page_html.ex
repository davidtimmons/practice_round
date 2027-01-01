defmodule PracticeRoundWeb.PageHTML do
  @moduledoc """
  Renders HTML templates for `PracticeRoundWeb.PageController`, separating
  page markup from request handling.
  """

  use PracticeRoundWeb, :html

  embed_templates "page_html/*"
end
