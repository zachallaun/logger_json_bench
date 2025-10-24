import Config

config :logger, :default_handler,
  formatter: LoggerJSON.Formatters.Datadog.new(metadata: :all, hostname: :unset)
