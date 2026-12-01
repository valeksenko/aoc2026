defmodule AoC2026.Day01.Part1 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/1
  """
  @behaviour AoC2026.Day

  @impl AoC2026.Day
  def run(data) do
    data
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
