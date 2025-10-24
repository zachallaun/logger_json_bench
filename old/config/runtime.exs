import Config

config :logger, backends: [LoggerJSON]

config :logger_json, :backend,
  metadata: :all,
  formatter: LoggerJSON.Formatters.DatadogLogger,
  formatter_opts: %{hostname: :unset}
