defmodule AoC2026.Day03.Part1Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day03.Part1
  import AoC2026.Day03.Part1
  import TestHelper

  test "runs for sample input" do
    assert 2 == run(read_example(:day03))
    assert 30 == run(read_example(:day03_1))
  end
end
