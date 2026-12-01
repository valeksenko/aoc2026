defmodule AoC2026.Day01.Part2 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/1#part2
  """
  @behaviour AoC2026.Day

  @impl AoC2026.Day
  def run(data) do
    data
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
