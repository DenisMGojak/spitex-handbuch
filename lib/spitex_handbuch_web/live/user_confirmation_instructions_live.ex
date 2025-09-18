defmodule SpitexHandbuchWeb.UserConfirmationInstructionsLive do
  use SpitexHandbuchWeb, :live_view

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-sm">
      <.header class="text-center">Resend confirmation instructions</.header>
      <p class="text-center text-sm text-zinc-600 mt-3">
        We'll send confirmation instructions to your email
      </p>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
