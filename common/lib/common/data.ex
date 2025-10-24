defmodule Common.Data do
  @moduledoc """
  Data utilities for the benchmark.
  """

  def message do
    Faker.StarWars.quote()
  end

  def metadata(size) do
    generate_map(size)
  end

  def print_metadata(size) do
    size |> metadata() |> IO.inspect(limit: :infinity)
  end

  ## Private

  defp generate_map(size, funs \\ scalars() ++ composites()) do
    1..size
    |> Enum.map(fn _ ->
      key = String.to_atom(Faker.Person.name())
      value = Enum.random(funs).()
      {key, value}
    end)
    |> Map.new()
  end

  defp generate_list(size, funs) do
    Enum.map(1..size, fn _ -> Enum.random(funs).() end)
  end

  defp composites do
    [
      fn -> generate_map(Enum.random(1..10), scalars()) end,
      fn -> generate_list(Enum.random(1..20), scalars()) end
    ]
  end

  defp scalars do
    [
      &Faker.UUID.v4/0,
      &Faker.Lorem.sentence/0,
      &Faker.Phone.EnUs.phone/0,
      &Faker.Internet.email/0,
      &Faker.Internet.user_name/0,
      &Faker.Vehicle.options/0
    ]
  end
end
