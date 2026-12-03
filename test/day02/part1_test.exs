defmodule AoC2026.Day02.Part1Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day02.Part1
  import AoC2026.Day02.Part1

  test "runs for sample input" do
    assert 16 == run(["obbvb"])
    assert 11 == run(["roygbv"])
    assert 30 == run(["vbgyor"])
    assert 35 == run(["vvvvvv"])
  end
end
