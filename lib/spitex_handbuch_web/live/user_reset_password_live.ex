defmodule SpitexHandbuchWeb.UserResetPasswordLive do
  use SpitexHandbuchWeb, :live_view

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-sm">
      <.header class="text-center">Reset your password</.header>
      <p class="text-center text-sm text-zinc-600 mt-3">
        Enter your new password below
      </p>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
