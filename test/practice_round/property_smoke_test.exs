defmodule PracticeRound.PropertySmokeTest do
  @moduledoc """
  Verifies property-based test execution with StreamData.
  """

  use ExUnit.Case, async: true
  use ExUnitProperties

  describe "Enum.reverse/1" do
    property "returns the original list when applied twice" do
      check all(list <- list_of(integer())) do
        assert list |> Enum.reverse() |> Enum.reverse() == list
      end
    end
  end
end
