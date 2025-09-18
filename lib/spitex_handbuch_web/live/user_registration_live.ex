defmodule SpitexHandbuchWeb.UserRegistrationLive do
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Accounts.User
  alias SpitexHandbuch.Domain

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-sm">
      <.header class="text-center">
        Register for an account
        <:subtitle>Already have an account?
          <.link navigate={~p"/users/log_in"} class="font-semibold text-brand hover:underline">
            Sign in
          </.link>
          to your account now.
        </:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="registration_form"
        phx-submit="save"
        phx-change="validate"
        phx-trigger-action={@trigger_submit}
        action={~p"/users/log_in?_action=registered"}
        method="post"
      >
        <.error :if={@check_errors}>
          Oops, something went wrong! Please check the errors below.
        </.error>

        <.input field={@form[:email]} type="email" label="Email" required />
        <.input field={@form[:password]} type="password" label="Password" required />
        <.input field={@form[:first_name]} type="text" label="First Name" required />
        <.input field={@form[:last_name]} type="text" label="Last Name" required />

        <:actions>
          <.button phx-disable-with="Creating account..." class="w-full">Create an account</.button>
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
    case Ash.create(Domain, User, user_params) do
      {:ok, _user} ->
        {:noreply,
         socket
         |> put_flash(:info, "User created successfully.")
         |> redirect(to: ~p"/users/log_in")}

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
