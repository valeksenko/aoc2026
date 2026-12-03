defmodule AoC2026.Day02.Part2Test do
  @moduledoc false
  use ExUnit.Case
  doctest AoC2026.Day02.Part2
  import AoC2026.Day02.Part2

  test "runs for sample input" do
    assert 32 == run(["rybryb"])
    assert 33 == run(["vrvbvg"])
    assert 55 == run(["groovyyoyo"])
    assert 103 == run(["roygbvroygbvroygbv"])
  end
end
