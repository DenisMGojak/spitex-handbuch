import Config

# Configure the database
config :spitex_handbuch, SpitexHandbuch.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "spitex_handbuch_dev",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

# For development, we disable any cache and enable
# debugging and code reloading.
#
# The watchers configuration can be used to run external
# watchers to your application. For example, we use it
# to bundle .js and .css sources. By default, we use
# esbuild. For more information, see:
# https://hexdocs.pm/phoenix/asset_management.html
config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
  # Binding to loopback ipv4 address prevents access from other machines.
  # Change to `ip: {0, 0, 0, 0}` to allow access from other machines.
  http: [ip: {127, 0, 0, 1}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "UYO/HG615sCzpVd31P6HY0xP51sqhMzb3dkPzKScVNRRI6txBeCHwyEAqP5vY5V8",
  live_view: [signing_salt: "UYO/HG615sCzpVd31P6HY0xP51sqhMzb3dkPzKScVNRRI6txBeCHwyEAqP5vY5V8"],
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:default, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:default, ~w(--watch)]}
  ]

# ## SSL Support
#
# To get SSL working, you will need to add the `https` key
# to your endpoint configuration:
#
#     config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
#       https: [
#         ...,
#         port: 443,
#         cipher_suite: :strong,
#         keyfile: "priv/cert/selfsigned_key.pem",
#         certfile: "priv/cert/selfsigned.pem"
#       ]
#
# The `cipher_suite` is set to `:strong` to support only the
# latest and more secure SSL ciphers. This means old browsers
# and clients may not be supported. You can set it to
# `:compatible` for wider support.
#
# `:keyfile` and `:certfile` expect an absolute path to the key
# and cert in disk or a relative path inside priv, for example
# "priv/cert/selfsigned_key.pem". For all supported SSL options
# see https://hexdocs.pm/plug/Plug.SSL.html#configure/1
#
# We also recommend setting `force_ssl` in your endpoint, ensuring
# no data is ever sent via http, always redirecting to https:
#
#     config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
#       force_ssl: [hsts: true]
#
# Check `Plug.SSL` for all available options in `force_ssl`.

# Watch static and templates for browser reloading.
config :spitex_handbuch, SpitexHandbuchWeb.Endpoint,
  live_reload: [
    patterns: [
      ~r"priv/static/.*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/spitex_handbuch_web/(controllers|live|components)/.*(ex|heex)$"
    ]
  ]

# Enable dev routes for dashboard and mailbox
config :spitex_handbuch, dev_routes: true

# Do not include metadata nor timestamps in development logs
config :logger, :console, format: "[$level] $message\n"

# Set a higher stacktrace during development. Avoid configuring such
# in production as building large stacktraces may be expensive.
config :phoenix, :stacktrace_depth, 20

# Initialize plugs at runtime for faster development compilation
config :phoenix, :plug_init_mode, :runtime
