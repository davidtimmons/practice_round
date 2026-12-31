defmodule PracticeRound.RuntimePortTest do
  @moduledoc """
  Verifies local OS subprocess execution for Elixir and Node.js
  so future code runners can capture stdout through ports.
  """

  use ExUnit.Case, async: true

  @port_timeout_ms 10_000

  describe "Port.open/2 with :spawn_executable" do
    test "spawns elixir as a local subprocess and captures its stdout" do
      assert {:ok, 0, "42"} = run_port("elixir", ["-e", "IO.write(6 * 7)"])
    end

    test "spawns node as a local subprocess and captures its stdout" do
      assert {:ok, 0, "42"} = run_port("node", ["-e", "process.stdout.write(String(6 * 7))"])
    end
  end

  # Spawns the named executable through a port and returns its exit status and stdout.
  @spec run_port(String.t(), [String.t()]) ::
          {:ok, non_neg_integer(), binary()}
          | {:error, {:executable_not_found, String.t()} | :timeout}
  defp run_port(executable_name, args) do
    case System.find_executable(executable_name) do
      nil ->
        {:error, {:executable_not_found, executable_name}}

      executable ->
        port = Port.open({:spawn_executable, executable}, [:binary, :exit_status, args: args])
        deadline = System.monotonic_time(:millisecond) + @port_timeout_ms
        collect_port_output(port, [], deadline)
    end
  end

  # Collects stdout chunks from an open port until exit or timeout.
  @spec collect_port_output(port(), [binary()], integer()) ::
          {:ok, non_neg_integer(), binary()} | {:error, :timeout}
  defp collect_port_output(port, chunks, deadline) do
    remaining = deadline - System.monotonic_time(:millisecond)
    receive_port_output(port, chunks, deadline, remaining)
  end

  # Waits for port output until the remaining timeout elapses.
  @spec receive_port_output(port(), [binary()], integer(), integer()) ::
          {:ok, non_neg_integer(), binary()} | {:error, :timeout}
  defp receive_port_output(port, _chunks, _deadline, remaining) when remaining <= 0 do
    timeout_port(port)
  end

  defp receive_port_output(port, chunks, deadline, remaining) do
    receive do
      {^port, {:data, chunk}} ->
        collect_port_output(port, [chunk | chunks], deadline)

      {^port, {:exit_status, status}} ->
        {:ok, status, chunks |> Enum.reverse() |> IO.iodata_to_binary()}
    after
      remaining ->
        timeout_port(port)
    end
  end

  # Closes an open port and returns a timeout error.
  @spec timeout_port(port()) :: {:error, :timeout}
  defp timeout_port(port) do
    if Port.info(port) != nil, do: Port.close(port)
    {:error, :timeout}
  end
end
