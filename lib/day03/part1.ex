defmodule AoC2026.Day03.Part1 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/3
  """
  @behaviour AoC2026.Day

  @impl AoC2026.Day
  def run(data) do
    data
    |> to_forrest()
    |> count_squares()
  end

  defp count_squares({max_x, max_y, forrest}) do
    forrest
    |> Enum.reject(fn {x, y} -> x == max_x || y == max_y end)
    |> Enum.sort()
    |> Enum.map(&square_count(&1, forrest))
    |> Enum.sum()
  end

  defp square_count({tx, ty}, forrest) do
    forrest
    |> Enum.filter(fn {x, y} -> y == ty && x > tx end)
    |> Enum.count(&is_square(&1, tx, ty, forrest))
  end

  defp is_square({x, _}, tx, ty, forrest) do
    MapSet.member?(forrest, {tx, ty + (x - tx)}) && MapSet.member?(forrest, {x, ty + (x - tx)})
  end

  defp to_forrest(data) do
    {
      (data |> hd() |> String.length()) - 1,
      (data |> length()) - 1,
      data |> Enum.with_index() |> Enum.reduce(MapSet.new(), &add_row/2)
    }
  end

  defp add_row({row, y}, forrest) do
    row
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.reduce(forrest, fn {v, x}, f -> if v == "#", do: MapSet.put(f, {x, y}), else: f end)
  end
end
