defmodule SpitexHandbuchWeb.PageLive do
  use SpitexHandbuchWeb, :live_view


  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-gray-50">
      <!-- Header -->
      <header class="bg-white shadow-sm border-b">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex justify-between items-center py-4">
            <div class="flex items-center">
              <h1 class="text-2xl font-bold text-gray-900">Spitex Bemeda Handbuch</h1>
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
              <div class="flex justify-between items-start mb-6">
                <div>
                  <h2 class="text-lg font-medium text-gray-900 mb-2">Willkommen zum Spitex Bemeda Handbuch</h2>
                  <p class="text-gray-600">
                    Dieses digitale Handbuch enthält alle wichtigen Informationen, Prozesse und Richtlinien
                    für die Spitex Bemeda Organisation.
                  </p>
                </div>
                <a href="/create-process" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 flex items-center space-x-2">
                  <i class="fas fa-plus"></i>
                  <span>Neuen Prozess erstellen</span>
                </a>
              </div>

              <!-- Navigation Menu -->
              <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
                <a href="/pages/ablauf-verordnung" class="bg-blue-50 p-4 rounded-lg hover:bg-blue-100 transition-colors">
                  <h3 class="font-medium text-blue-900">Ablauf-Verordnung</h3>
                  <p class="text-sm text-blue-700">Verfahren und Abläufe</p>
                </a>
                <a href="/pages/hygiene" class="bg-green-50 p-4 rounded-lg hover:bg-green-100 transition-colors">
                  <h3 class="font-medium text-green-900">Hygiene</h3>
                  <p class="text-sm text-green-700">Hygienevorschriften</p>
                </a>
                <a href="/pages/pflegeplanung" class="bg-purple-50 p-4 rounded-lg hover:bg-purple-100 transition-colors">
                  <h3 class="font-medium text-purple-900">Pflegeplanung</h3>
                  <p class="text-sm text-purple-700">Pflegeprozesse</p>
                </a>
                <a href="/pages/neue-klienten" class="bg-orange-50 p-4 rounded-lg hover:bg-orange-100 transition-colors">
                  <h3 class="font-medium text-orange-900">Neue Klienten</h3>
                  <p class="text-sm text-orange-700">Aufnahmeverfahren</p>
                </a>
              </div>

              <!-- Process Matrix -->
              <div class="bg-gray-50 p-6 rounded-lg">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Prozess-Matrix</h3>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                  <div class="bg-white p-4 rounded border">
                    <div class="flex items-center justify-between mb-2">
                      <h4 class="font-medium">Eintritt</h4>
                      <span class="px-2 py-1 text-xs bg-green-100 text-green-800 rounded">Genehmigt</span>
                    </div>
                    <p class="text-sm text-gray-600">Aufnahmeverfahren für neue Klienten</p>
                  </div>
                  <div class="bg-white p-4 rounded border">
                    <div class="flex items-center justify-between mb-2">
                      <h4 class="font-medium">Hygiene</h4>
                      <span class="px-2 py-1 text-xs bg-green-100 text-green-800 rounded">Genehmigt</span>
                    </div>
                    <p class="text-sm text-gray-600">Hygienevorschriften und -maßnahmen</p>
                  </div>
                  <div class="bg-white p-4 rounded border">
                    <div class="flex items-center justify-between mb-2">
                      <h4 class="font-medium">Pflegeplanung</h4>
                      <span class="px-2 py-1 text-xs bg-yellow-100 text-yellow-800 rounded">Entwurf</span>
                    </div>
                    <p class="text-sm text-gray-600">Individuelle Pflegeplanung</p>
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

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
