defmodule SpitexHandbuchWeb.UserLoginLive do
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Accounts.User
  alias SpitexHandbuch.Domain

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-sm">
      <.header class="text-center">
        Sign in to account
        <:subtitle>Don't have an account?
          <.link navigate={~p"/users/register"} class="font-semibold text-brand hover:underline">
            Register
          </.link>
          for an account now.
        </:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="login_form"
        phx-submit="save"
        phx-change="validate"
        phx-trigger-action={@trigger_submit}
        action={~p"/users/log_in"}
        method="post"
      >
        <.error :if={@check_errors}>
          Oops, something went wrong! Please check the errors below.
        </.error>

        <.input field={@form[:email]} type="email" label="Email" required />
        <.input field={@form[:password]} type="password" label="Password" required />

        <:actions>
          <.button phx-disable-with="Signing in..." class="w-full">Sign in</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    changeset = Ash.Changeset.for_create(User, :register, %{})
    form = to_form(changeset, as: "user")

    socket =
      socket
      |> assign(trigger_submit: false, check_errors: false)
      |> assign_form(form)

    {:ok, socket}
  end

  def handle_event("save", %{"user" => user_params}, socket) do
    case AshAuthentication.authenticate(Domain, User, user_params) do
      {:ok, _user} ->
        {:noreply,
         socket
         |> put_flash(:info, "Successfully logged in.")
         |> redirect(to: ~p"/")}

      {:error, changeset} ->
        {:noreply, assign(socket, form: to_form(changeset, as: "user"))}
    end
  end

  def handle_event("validate", %{"user" => user_params}, socket) do
    changeset = Ash.Changeset.for_create(User, :register, user_params)
    form = to_form(changeset, as: "user")

    {:noreply, assign(socket, form: form)}
  end
end
