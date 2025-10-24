defmodule Common do
  @moduledoc """
  Common utilities for the benchmark.
  """

  require Logger

  def bench(name, inputs, parallels \\ [1]) do
    for parallel <- parallels do
      do_bench(name, inputs, parallel)
    end
  end

  defp do_bench(name, inputs, parallel) do
    title = "#{name} / parallel=#{parallel}"
    bars = String.duplicate("-", String.length(title))
    IO.puts(:stderr, "\n\n#{title}\n#{bars}")

    Benchee.run(
      %{
        "Logger.info/2" => &__MODULE__.log/1
      },
      inputs: inputs,
      formatters: [Common.StderrConsole],
      parallel: parallel,
      warmup: 0.1,
      time: 1,
      print: [
        benchmarking: false,
        configuration: false,
        fast_warning: false
      ]
    )
  end

  def log(metadata) do
    Logger.info(Common.Data.message(), metadata)
  end
end
