defmodule SpitexHandbuchWeb.PageViewerLive do
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Handbook.Page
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
                <div class="space-y-4">
                  <div class="bg-gray-50 p-4 rounded-lg">
                    <p class="text-sm text-gray-600">Anmelden um Kommentare zu sehen und zu schreiben.</p>
                    <a href="/users/log_in" class="text-blue-600 hover:text-blue-800 text-sm">Jetzt anmelden →</a>
                  </div>
                </div>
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
        socket = assign(socket, :page, page)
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
end
