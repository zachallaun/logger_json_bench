# LoggerJSON Benchmark

This monorepo contains a benchmark for the `LoggerJSON` library between the v5.1.4 and v7.0.4 releases.

## Running the Benchmark

To run the benchmark, check out this repository and run:

```bash
./bench
```

This will fetch dependencies, compile each project, and run the benchmark.

## Benchmark Setup

This repository contains three projects:
- `common`: Common utilities and setup for the benchmark.
- `old`: Project configured for `LoggerJSON` v5.1.4 and `Jason`
- `new`: Project configured for `LoggerJSON` v7.0.4 and `JSON`

Each of `old` and `new` depend on `common`, which defines the benchmark.
They're both essentially shells, only differing in their `:logger_json` dependency and Logger configurations.

At the top level, `bench` is a script that fetches a small, medium, and large input map from `common` and then runs the benchmark for `old` and `new` with the same inputs. The Benchee setup uses a custom formatter that writes to `:stderr` instead of `:stdout` – this lets us forward `1>/dev/null` while running the benchmark so that writing to the terminal is not a bottleneck.

### `old` - LoggerJSON v5.1.4 using Jason

```elixir
# old/config/runtime.exs
config :logger, backends: [LoggerJSON]

config :logger_json, :backend,
  metadata: :all,
  formatter: LoggerJSON.Formatters.DatadogLogger,
  formatter_opts: %{hostname: :unset}

```

### `new` - LoggerJSON v7.0.4 using JSON

```elixir
# new/config/config.exs
config :logger_json, encoder: JSON

# new/config/runtime.exs
config :logger, :default_handler,
  formatter: LoggerJSON.Formatters.Datadog.new(metadata: :all, hostname: :unset)
```

## Results

Results from 2025-10-24 on a MacBook Pro M4 Max.

These results suggest that `LoggerJSON` v7.0.4 is faster in all cases, but massively so when logging from parallel processes. v5.1.4 appears to be single-tracking log messages in a way that v7.0.4 is not.

One major difference is that v5.1.4 works as a `:logger` backend, whereas v7.0.4 is a formatter for the default handler.

```
LoggerJSON 7.0.4 / JSON / parallel=1
------------------------------------

##### With input map (10 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2               77.64 K       12.88 μs    ±11.00%       12.38 μs       17.83 μs
Logger.info/2 (5.1.4)       58.81 K       17.00 μs   ±363.68%        3.33 μs      342.87 μs

Comparison:
Logger.info/2               77.64 K
Logger.info/2 (5.1.4)       58.81 K - 1.32x slower +4.12 μs

##### With input map (100 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2               11.59 K       86.26 μs     ±9.53%       84.17 μs      119.58 μs
Logger.info/2 (5.1.4)        7.66 K      130.50 μs   ±390.55%        9.92 μs     2468.91 μs

Comparison:
Logger.info/2               11.59 K
Logger.info/2 (5.1.4)        7.66 K - 1.51x slower +44.23 μs

##### With input map (1000 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2                928.81        1.08 ms    ±15.06%        1.01 ms        1.66 ms
Logger.info/2 (5.1.4)        637.20        1.57 ms   ±416.45%       0.104 ms       33.26 ms

Comparison:
Logger.info/2                928.81
Logger.info/2 (5.1.4)        637.20 - 1.46x slower +0.49 ms


LoggerJSON 7.0.4 / JSON / parallel=16
-------------------------------------

##### With input map (10 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2               24.87 K       40.20 μs   ±121.04%       26.50 μs      156.25 μs
Logger.info/2 (5.1.4)        3.30 K      302.91 μs    ±67.02%      356.54 μs      677.58 μs

Comparison:
Logger.info/2               24.87 K
Logger.info/2 (5.1.4)        3.30 K - 7.53x slower +262.71 μs

##### With input map (100 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2                7.13 K       0.140 ms   ±107.37%       0.117 ms        0.36 ms
Logger.info/2 (5.1.4)        0.39 K        2.56 ms    ±57.43%        2.94 ms        5.00 ms

Comparison:
Logger.info/2                7.13 K
Logger.info/2 (5.1.4)        0.39 K - 18.24x slower +2.42 ms

##### With input map (1000 keys) #####
Name                            ips        average  deviation         median         99th %
Logger.info/2                479.29        2.09 ms   ±189.94%        1.61 ms        4.17 ms
Logger.info/2 (5.1.4)         31.93       31.32 ms    ±59.05%       36.68 ms       64.49 ms

Comparison:
Logger.info/2                479.29
Logger.info/2 (5.1.4)         31.93 - 15.01x slower +29.23 ms
```
