defmodule SpitexHandbuchWeb.UserConfirmationLive do
  use SpitexHandbuchWeb, :live_view

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-sm">
      <.header class="text-center">Confirm your account</.header>
      <p class="text-center text-sm text-zinc-600 mt-3">
        Please confirm your email address
      </p>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
