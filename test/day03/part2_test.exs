defmodule AoC2026.Day03.Part2Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day03.Part2
  import AoC2026.Day03.Part2
  import TestHelper

  test "runs for sample input" do
    assert 6 == run(read_example(:day03_2))
    assert 196 == run(read_example(:day03_3))
  end
end
