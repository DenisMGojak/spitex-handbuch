defmodule SpitexHandbuchWeb.UserAuth do
  @moduledoc """
  User authentication functions for LiveView
  """
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Accounts.User
  alias SpitexHandbuch.Domain

  def on_mount(:mount_current_user, _params, session, socket) do
    socket = assign_new(socket, :current_user, fn ->
      if user_token = session["user_token"] do
        case Ash.get(Domain, User, user_token) do
          {:ok, user} -> user
          {:error, _} -> nil
        end
      else
        nil
      end
    end)

    {:cont, socket}
  end

  def on_mount(:ensure_authenticated, _params, session, socket) do
    socket = assign_new(socket, :current_user, fn ->
      if user_token = session["user_token"] do
        case Ash.get(Domain, User, user_token) do
          {:ok, user} -> user
          {:error, _} -> nil
        end
      else
        nil
      end
    end)

    if socket.assigns.current_user do
      {:cont, socket}
    else
      socket =
        socket
        |> Phoenix.LiveView.put_flash(:error, "You must log in to access this page.")
        |> Phoenix.LiveView.redirect(to: ~p"/users/log_in")

      {:halt, socket}
    end
  end

  def on_mount(:redirect_if_user_is_authenticated, _params, session, socket) do
    socket = assign_new(socket, :current_user, fn ->
      if user_token = session["user_token"] do
        case Ash.get(Domain, User, user_token) do
          {:ok, user} -> user
          {:error, _} -> nil
        end
      else
        nil
      end
    end)

    if socket.assigns.current_user do
      socket = Phoenix.LiveView.redirect(socket, to: ~p"/")
      {:halt, socket}
    else
      {:cont, socket}
    end
  end

  def log_in_user(conn, user) do
    token = AshAuthentication.Token.for_user(user)
    conn
    |> Phoenix.Controller.put_session(:user_token, token)
    |> Phoenix.Controller.redirect(to: ~p"/")
  end

  def log_out_user(conn) do
    Phoenix.Controller.delete_session(conn, :user_token)
  end
end
