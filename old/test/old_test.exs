defmodule OldTest do
  use ExUnit.Case
  doctest Old

  test "greets the world" do
    assert Old.hello() == :world
  end
end
