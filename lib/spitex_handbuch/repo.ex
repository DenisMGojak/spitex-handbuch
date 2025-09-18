defmodule SpitexHandbuch.Repo do
  use Ecto.Repo,
    otp_app: :spitex_handbuch,
    adapter: Ecto.Adapters.Postgres
end
