import Config

# config/runtime.exs is executed for all environments, including
# during releases. It is executed after config/config.exs and
# config/prod.exs, which is why it is used to set environment
# variables that depend on the compilation environment.

# General application configuration
config :spitex_handbuch,
  ecto_repos: [SpitexHandbuch.Repo],
  ash_domains: [SpitexHandbuch.Domain]

# Configures the endpoint
config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  live_view: [signing_salt: "UYO/HG615sCzpVd31P6HY0xP51sqhMzb3dkPzKScVNRRI6txBeCHwyEAqP5vY5V8"],
  secret_key_base: "UYO/HG615sCzpVd31P6HY0xP51sqhMzb3dkPzKScVNRRI6txBeCHwyEAqP5vY5V8"

# Configures Elixir's Logger
config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
