defmodule AoC2026.Day05.Part1 do
  @moduledoc """
    @see https://adventofcode.com/2026/day/5
  """
  @behaviour AoC2026.Day

  @impl AoC2026.Day
  def run([data]) do
    data
    |> String.split()
    |> combos()
    |> Enum.map(&press/1)
    |> Enum.uniq()
    |> Enum.sum()
  end

  defp combos(buttons) do
    1..3
    |> Enum.flat_map(&permutations(buttons, &1))
  end

  defp press(sequence) do
    sequence
    |> Enum.reduce(0, &exec/2)
  end

  def permutations(_, 0), do: [[]]
  def permutations([], _), do: []
  def permutations(list, r) do
    for x <- list,
      rest <- permutations(list, r - 1), do: [x | rest]
  end

  defp exec("[oct]", n), do: n |> Integer.to_string(8) |> String.to_integer()
  defp exec("[bksp]", n), do: n |> Integer.digits() |> Enum.drop(-1) |> Integer.undigits()
  defp exec(<<"[", from::binary-size(1), "->", to::binary-size(1), "]">>, n), do: n |> Integer.to_string() |> String.replace(from, to) |> String.to_integer()
  defp exec(<<"[*", d::binary-size(1), "]">>, n), do: n * String.to_integer(d)
  defp exec(<<"[/", d::binary-size(1), "]">>, n), do: div(n, String.to_integer(d))
  defp exec(<<"[", d::binary-size(1), "]">>, n), do: n |> Integer.digits() |> List.insert_at(-1, String.to_integer(d)) |> Integer.undigits()
end
