defmodule AoC2026.Day05.Part1Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day05.Part1
  import AoC2026.Day05.Part1
  import TestHelper

  test "runs for sample input" do
    assert 4268 == run(read_example(:day05))
  end
end
