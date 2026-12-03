defmodule AoC2026.Day02.Part1 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/2
  """
  @behaviour AoC2026.Day

  @colors ["r", "o", "y", "g", "b", "v"]

  @impl AoC2026.Day
  def run([data]) do
    data
    |> String.graphemes()
    |> distance()
  end

  defp distance(program) do
    @colors
    |> Stream.cycle()
    |> Stream.drop(1)
    |> Enum.reduce_while({program, 0}, &next/2)
  end

  defp next(_, {[], count}), do: {:halt, count}
  defp next(color, {[color | program], count}), do: {:cont, {program, count + 1}}
  defp next(_, {program, count}), do: {:cont, {program, count + 1}}
end
