defmodule SpitexHandbuchWeb.PageViewerLive do
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Handbook.Page
  alias SpitexHandbuch.Handbook.Comment
  alias SpitexHandbuch.Domain

  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-gray-50">
      <!-- Header -->
      <header class="bg-white shadow-sm border-b">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex justify-between items-center py-4">
            <div class="flex items-center">
              <a href="/" class="text-blue-600 hover:text-blue-800">← Zurück zum Handbuch</a>
            </div>
            <div class="flex items-center space-x-4">
              <a href="/users/log_in" class="text-gray-700 hover:text-gray-900">Anmelden</a>
              <a href="/users/register" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">Registrieren</a>
            </div>
          </div>
        </div>
      </header>

      <!-- Main Content -->
      <main class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div class="px-4 py-6 sm:px-0">
          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="px-4 py-5 sm:p-6">
              <h1 class="text-3xl font-bold text-gray-900 mb-6"><%= @page.title %></h1>

              <!-- Page Content -->
              <div class="prose max-w-none">
                <div id="page-content" phx-hook="LoadPageContent" data-page-slug={@page.slug}>
                  <div class="animate-pulse">
                    <div class="h-4 bg-gray-200 rounded w-3/4 mb-4"></div>
                    <div class="h-4 bg-gray-200 rounded w-1/2 mb-4"></div>
                    <div class="h-4 bg-gray-200 rounded w-5/6 mb-4"></div>
                  </div>
                </div>
              </div>

              <!-- Comments Section -->
              <div class="mt-12 border-t pt-8">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Kommentare</h3>

                <%= if @current_user do %>
                  <!-- Comment Form -->
                  <div class="mb-6">
                    <.simple_form for={@comment_form} phx-submit="add_comment" class="space-y-4">
                      <.input field={@comment_form[:content]} type="textarea" label="Kommentar hinzufügen" rows="3" required />
                      <.input field={@comment_form[:section_reference]} type="text" label="Bezug zu Abschnitt (optional)" placeholder="z.B. Händehygiene, Schritt 3" />
                      <:actions>
                        <.button phx-disable-with="Speichern..." class="bg-blue-600 hover:bg-blue-700">
                          Kommentar hinzufügen
                        </.button>
                      </:actions>
                    </.simple_form>
                  </div>

                  <!-- Existing Comments -->
                  <div class="space-y-4">
                    <%= for comment <- @comments do %>
                      <div class="bg-gray-50 p-4 rounded-lg">
                        <div class="flex items-start justify-between">
                          <div class="flex-1">
                            <%= if comment.section_reference do %>
                              <div class="text-xs text-blue-600 font-medium mb-1">
                                Bezug: <%= comment.section_reference %>
                              </div>
                            <% end %>
                            <p class="text-gray-700 mb-2"><%= comment.content %></p>
                            <div class="text-xs text-gray-500">
                              Von <%= comment.author_name || comment.user.email %>
                              am <%= Calendar.strftime(comment.inserted_at, "%d.%m.%Y um %H:%M") %>
                            </div>
                          </div>
                          <%= if comment.user_id == @current_user.id do %>
                            <button phx-click="delete_comment" phx-value-id={comment.id}
                                    phx-confirm="Sind Sie sicher, dass Sie diesen Kommentar löschen möchten?"
                                    class="text-red-600 hover:text-red-800 text-xs">
                              Löschen
                            </button>
                          <% end %>
                        </div>
                      </div>
                    <% end %>

                    <%= if @comments == [] do %>
                      <div class="bg-gray-50 p-4 rounded-lg text-center">
                        <p class="text-gray-600">Noch keine Kommentare vorhanden. Seien Sie der Erste!</p>
                      </div>
                    <% end %>
                  </div>
                <% else %>
                  <div class="bg-gray-50 p-4 rounded-lg">
                    <p class="text-sm text-gray-600">Anmelden um Kommentare zu sehen und zu schreiben.</p>
                    <a href="/users/log_in" class="text-blue-600 hover:text-blue-800 text-sm">Jetzt anmelden →</a>
                  </div>
                <% end %>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
    """
  end

  def mount(%{"slug" => slug}, _session, socket) do
    case Page.by_slug(slug) do
      {:ok, page} ->
        comments = Comment.by_page(page.id) |> Domain.read!()
        comment_form = AshPhoenix.Form.for_create(Comment, :create_comment, domain: Domain)

        socket =
          socket
          |> assign(:page, page)
          |> assign(:comments, comments)
          |> assign(:comment_form, comment_form)

        {:ok, socket}
      {:error, _} ->
        socket =
          socket
          |> put_flash(:error, "Seite nicht gefunden")
          |> redirect(to: ~p"/")
        {:ok, socket}
    end
  end

  def mount(_params, _session, socket) do
    socket =
      socket
      |> put_flash(:error, "Seite nicht gefunden")
      |> redirect(to: ~p"/")
    {:ok, socket}
  end

  def handle_event("add_comment", %{"form" => comment_params}, socket) do
    %{page: page, current_user: current_user} = socket.assigns

    # Add page_id and user_id to the comment parameters
    comment_attrs =
      comment_params
      |> Map.put("page_id", page.id)
      |> Map.put("user_id", current_user.id)
      |> Map.put("author_name", current_user.email)

    case AshPhoenix.Form.submit(socket.assigns.comment_form, params: comment_attrs, domain: Domain) do
      {:ok, _comment} ->
        # Reload comments and reset form
        comments = Comment.by_page(page.id) |> Domain.read!()
        comment_form = AshPhoenix.Form.for_create(Comment, :create_comment, domain: Domain)

        socket =
          socket
          |> assign(:comments, comments)
          |> assign(:comment_form, comment_form)
          |> put_flash(:info, "Kommentar wurde hinzugefügt.")

        {:noreply, socket}

      {:error, form} ->
        socket =
          socket
          |> assign(:comment_form, form)
          |> put_flash(:error, "Fehler beim Hinzufügen des Kommentars.")

        {:noreply, socket}
    end
  end

  def handle_event("delete_comment", %{"id" => comment_id}, socket) do
    %{current_user: current_user, page: page} = socket.assigns

    case Domain.read!(Comment, comment_id) do
      comment when comment.user_id == current_user.id ->
        case Domain.destroy!(comment) do
          :ok ->
            # Reload comments
            comments = Comment.by_page(page.id) |> Domain.read!()

            socket =
              socket
              |> assign(:comments, comments)
              |> put_flash(:info, "Kommentar wurde gelöscht.")

            {:noreply, socket}

          {:error, _} ->
            socket = put_flash(socket, :error, "Fehler beim Löschen des Kommentars.")
            {:noreply, socket}
        end

      _ ->
        socket = put_flash(socket, :error, "Sie können nur Ihre eigenen Kommentare löschen.")
        {:noreply, socket}
    end
  end
end
