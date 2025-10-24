defmodule Common do
  @moduledoc """
  Common utilities for the benchmark.
  """

  require Logger

  def bench(name, inputs, parallel, save_opts) do
    title = "#{name} / parallel=#{parallel}"
    bars = String.duplicate("-", String.length(title))
    IO.puts(:stderr, "\n\n#{title}\n#{bars}")

    opts =
      save_opts ++
        [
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
        ]

    Benchee.run(
      %{
        "Logger.info/2" => &__MODULE__.log/1
      },
      opts
    )
  end

  def log(metadata) do
    Logger.info(Common.Data.message(), metadata)
  end
end
