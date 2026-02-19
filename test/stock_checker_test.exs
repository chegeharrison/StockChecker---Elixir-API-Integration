defmodule StockCheckerTest do
  use ExUnit.Case
  doctest StockChecker

  test "greets the world" do
    assert StockChecker.hello() == :world
  end
end
