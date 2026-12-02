# Elixir - Easy

defmodule ElixirSumList do
  @doc "Returns the sum of a list of numbers. An empty list sums to 0."
  def sum(numbers) do
    Enum.sum(numbers)
  end
end
