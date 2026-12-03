defmodule AoC2026.Day02.Part2 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/2#part2
  """
  @behaviour AoC2026.Day

  @colors ["r", "o", "y", "g", "b", "v"]

  @impl AoC2026.Day
  def run([data]) do
    data
    |> String.graphemes()
    |> order()
    |> distance()
  end

  defp distance(program) do
    @colors
    |> Stream.cycle()
    |> Stream.drop(1)
    |> Enum.reduce_while({program, 0}, &next/2)
  end

  defp order(program) do
    with ordered <- ordered_colors(@colors) do
      program
      |> Enum.sort_by(&Map.fetch!(ordered, &1))
    end
  end

  defp ordered_colors([first | colors]),
    do: [first | Enum.reverse(colors)] |> Enum.with_index() |> Map.new()

  defp next(_, {[], count}), do: {:halt, count}
  defp next(color, {[color | program], count}), do: {:cont, {program, count + 1}}
  defp next(_, {program, count}), do: {:cont, {program, count + 1}}
end
