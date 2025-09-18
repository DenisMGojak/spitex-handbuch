defmodule SpitexHandbuch.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SpitexHandbuchWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:spitex_handbuch, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SpitexHandbuch.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: SpitexHandbuch.Finch},
      # Start the Ecto repository
      SpitexHandbuch.Repo,
      # Start a worker by calling: SpitexHandbuch.Worker.start_link(arg)
      # {SpitexHandbuch.Worker, arg},
      # Start to serve requests, typically the last entry
      SpitexHandbuchWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SpitexHandbuch.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SpitexHandbuchWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
