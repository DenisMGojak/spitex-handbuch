defmodule SpitexHandbuchWeb.Plugs.Authentication do
  @moduledoc """
  Authentication plug for Ash Authentication
  """
  import Plug.Conn

  def init(opts), do: opts

  def call(conn, _opts) do
    # For now, just pass through - we'll implement proper authentication later
    conn
  end
end
