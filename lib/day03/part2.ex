defmodule AoC2026.Day03.Part2 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/3#part2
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
    |> Enum.flat_map(&squares(&1, forrest))
    |> Enum.map(&Enum.sort/1)
    |> Enum.uniq()
    |> Enum.count(&Enum.all?(&1, fn p -> MapSet.member?(forrest, p) end))
  end

  defp squares({tx, ty}, forrest) do
    0..tx
    |> Enum.flat_map(&offset_squares(tx - &1, tx, ty, forrest))
  end

  defp offset_squares(offset, tx, ty, forrest) do
    forrest
    |> Enum.filter(fn {x, y} -> y == ty + offset && x > tx - offset end)
    |> Enum.map(fn {x, y} ->
      [{tx, ty}, {x, y}, {tx - offset, ty + abs(x - tx)}, {x - offset, y + abs(x - tx)}]
    end)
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
