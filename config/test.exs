import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "your-secret-key-base-here",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Configure the database
config :spitex_handbuch, SpitexHandbuch.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "spitex_handbuch_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10
