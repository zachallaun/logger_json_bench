# LoggerJSON Benchmark

This monorepo contains a benchmark for the `LoggerJSON` library between the v5.1.4 and v7.0.4 releases.

It contains three Elixir projects:
- `common`: Common utilities and setup for the benchmark.
- `old`: Project configured for `LoggerJSON` v5.1.4 and `Jason`
- `new`: Project configured for `LoggerJSON` v7.0.4 and `JSON`

## Running the benchmark

To run the benchmark, check out this repository and run:

```bash
./bench
```

This will fetch dependencies, compile each project, and run the benchmark.

## Results

Results from 2025-10-24 on a MacBook Pro M4 Max.

These results suggest that `LoggerJSON` v7.0.4 is faster in all cases, but massively so when logging from parallel processes. v5.1.4 appears to be single-tracking log messages in a way that v7.0.4 is not.

| Benchmark | v5.1.4 | v7.0.4 | Change |
|-----------|--------|--------|--------|
| 10 keys, parallel=1 | 32.48K | 49.15K | +51% |
| 100 keys, parallel=1 | 6.52K | 9.95K | +52% |
| 1000 keys, parallel=1 | 612.59 | 926.05 | +51% |
| 10 keys, parallel=16 | 1.98K | 19.54K | +886% |
| 100 keys, parallel=16 | 355.36 | 5.89K | +1559% |
| 1000 keys, parallel=16 | 30.60 | 450.99 | +1373% |

```
Default Logger / parallel=1
---------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2      224.36 K        4.46 μs    ±48.96%           4 μs       12.71 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       90.60 K       11.04 μs    ±24.35%       10.17 μs       16.92 μs

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       13.32 K       75.08 μs    ±10.20%       74.08 μs       98.96 μs


LoggerJSON 5.1.4 / Jason / parallel=1
-------------------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       32.48 K       30.79 μs   ±394.55%        4.08 μs      638.81 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        6.52 K      153.40 μs   ±392.43%       11.08 μs     2933.19 μs

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        612.59        1.63 ms   ±406.93%       0.106 ms       34.77 ms


LoggerJSON 7.0.4 / JSON / parallel=1
------------------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       49.15 K       20.35 μs    ±13.16%       19.92 μs       26.83 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        9.95 K      100.50 μs     ±9.54%       99.58 μs      144.33 μs

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        926.05        1.08 ms    ±13.74%        1.02 ms        1.51 ms


Default Logger / parallel=16
----------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       31.54 K       31.70 μs   ±110.90%       19.13 μs      123.79 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       15.32 K       65.28 μs    ±89.01%       45.79 μs      183.75 μs

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        8.51 K      117.54 μs   ±212.29%       90.88 μs      375.08 μs


LoggerJSON 5.1.4 / Jason / parallel=16
--------------------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        1.98 K      505.50 μs    ±65.12%      587.27 μs     1145.83 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        355.36        2.81 ms    ±57.56%        3.28 ms        5.34 ms

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2         30.60       32.68 ms    ±63.69%       38.67 ms       68.76 ms


LoggerJSON 7.0.4 / JSON / parallel=16
-------------------------------------

##### With input map (10 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2       19.54 K       51.17 μs   ±107.82%       38.46 μs      205.33 μs

##### With input map (100 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        5.89 K      169.75 μs   ±138.21%      143.29 μs      412.07 μs

##### With input map (1000 keys) #####
Name                    ips        average  deviation         median         99th %
Logger.info/2        450.99        2.22 ms   ±186.69%        1.72 ms        4.93 ms
```
