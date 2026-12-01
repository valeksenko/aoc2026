defmodule AoC2026.Day01.Part1Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day01.Part1
  import AoC2026.Day01.Part1
  import TestHelper

  # TODO: paste the puzzle example into data/test/day01.txt and set the expected answer
  test "runs for sample input" do
    assert [] == run(read_example(:day01))
  end
end
