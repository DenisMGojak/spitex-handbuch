defmodule SpitexHandbuchWeb.ProcessCreatorLive do
  use SpitexHandbuchWeb, :live_view

  alias SpitexHandbuch.Handbook.Page
  alias SpitexHandbuch.Handbook.ProcessTemplates

  @departments [
    "Strategisch",
    "Administration", 
    "HR (Personal)",
    "Pflege",
    "Finanzen",
    "Marketing",
    "Lernende"
  ]

  @process_types [
    "process",
    "procedure", 
    "workflow",
    "policy",
    "guideline"
  ]

  @statuses [
    "draft",
    "review",
    "published",
    "archived"
  ]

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
              <h1 class="text-3xl font-bold text-gray-900 mb-6">
                <i class="fas fa-plus-circle text-blue-600"></i> Neuen Prozess erstellen
              </h1>

              <!-- Template Selection -->
              <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 mb-8">
                <h2 class="text-lg font-semibold text-blue-900 mb-3">Prozessvorlage wählen</h2>
                <p class="text-sm text-blue-700 mb-4">Wählen Sie eine Vorlage basierend auf bestehenden Prozessen oder erstellen Sie einen neuen Prozess von Grund auf.</p>
                
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
                  <%= for template <- @templates do %>
                    <button 
                      type="button" 
                      phx-click="load_template" 
                      phx-value-template-id={template.id}
                      class="bg-white border border-blue-200 rounded-lg p-4 hover:bg-blue-50 hover:border-blue-300 transition-colors text-left"
                    >
                      <h3 class="font-medium text-gray-900 mb-1"><%= template.name %></h3>
                      <p class="text-sm text-gray-600 mb-2"><%= template.description %></p>
                      <span class="inline-block bg-blue-100 text-blue-800 text-xs px-2 py-1 rounded">
                        <%= String.capitalize(template.category) %>
                      </span>
                    </button>
                  <% end %>
                  
                  <button 
                    type="button" 
                    phx-click="clear_template"
                    class="bg-white border-2 border-dashed border-gray-300 rounded-lg p-4 hover:bg-gray-50 hover:border-gray-400 transition-colors text-left"
                  >
                    <h3 class="font-medium text-gray-900 mb-1">Leer beginnen</h3>
                    <p class="text-sm text-gray-600">Neuen Prozess von Grund auf erstellen</p>
                  </button>
                </div>
              </div>

              <form phx-submit="save_process" class="space-y-8">
                <!-- Basic Information -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Grundinformationen</h2>
                  
                  <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
                    <div>
                      <label for="title" class="block text-sm font-medium text-gray-700">Titel *</label>
                      <input 
                        type="text" 
                        name="title" 
                        id="title" 
                        value={@form_data[:title] || ""}
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="z.B. Ablauf Verordnung"
                        required
                      />
                    </div>

                    <div>
                      <label for="slug" class="block text-sm font-medium text-gray-700">URL-Slug *</label>
                      <input 
                        type="text" 
                        name="slug" 
                        id="slug" 
                        value={@form_data[:slug] || ""}
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="z.B. ablauf-verordnung"
                        required
                      />
                    </div>

                    <div>
                      <label for="page_type" class="block text-sm font-medium text-gray-700">Prozesstyp *</label>
                      <select 
                        name="page_type" 
                        id="page_type" 
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        required
                      >
                        <option value="">Bitte wählen...</option>
                        <%= for type <- @process_types do %>
                          <option value={type} selected={@form_data[:page_type] == type}>
                            <%= String.capitalize(type) %>
                          </option>
                        <% end %>
                      </select>
                    </div>

                    <div>
                      <label for="status" class="block text-sm font-medium text-gray-700">Status *</label>
                      <select 
                        name="status" 
                        id="status" 
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        required
                      >
                        <option value="">Bitte wählen...</option>
                        <%= for status <- @statuses do %>
                          <option value={status} selected={@form_data[:status] == status}>
                            <%= String.capitalize(status) %>
                          </option>
                        <% end %>
                      </select>
                    </div>
                  </div>

                  <div class="mt-6">
                    <label for="description" class="block text-sm font-medium text-gray-700">Beschreibung *</label>
                    <textarea 
                      name="description" 
                      id="description" 
                      rows="3"
                      class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="Kurze Beschreibung des Prozesses..."
                      required
                    >{@form_data[:description] || ""}</textarea>
                  </div>
                </div>

                <!-- Process Overview -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Prozessübersicht</h2>
                  
                  <div>
                    <label for="overview" class="block text-sm font-medium text-gray-700">Gesamtsicht *</label>
                    <textarea 
                      name="overview" 
                      id="overview" 
                      rows="4"
                      class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="Detaillierte Beschreibung des Prozesses, seiner Ziele und Abhängigkeiten..."
                      required
                    >{@form_data[:overview] || ""}</textarea>
                  </div>
                </div>

                <!-- Department Mapping -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Abteilungsmapping</h2>
                  <p class="text-sm text-gray-600 mb-4">Definieren Sie die Input/Output-Beziehungen zwischen Abteilungen</p>
                  
                  <div id="department-mappings" phx-hook="DepartmentMappings">
                    <%= for {mapping, index} <- Enum.with_index(@form_data[:department_mappings] || []) do %>
                      <div class="mapping-item border border-gray-200 rounded-lg p-4 mb-4" data-index={index}>
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-3">
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Von Abteilung</label>
                            <select name="department_mappings[][from]" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                              <option value="">Bitte wählen...</option>
                              <%= for dept <- @departments do %>
                                <option value={dept} selected={mapping[:from] == dept}><%= dept %></option>
                              <% end %>
                            </select>
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Zu Abteilung</label>
                            <select name="department_mappings[][to]" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                              <option value="">Bitte wählen...</option>
                              <%= for dept <- @departments do %>
                                <option value={dept} selected={mapping[:to] == dept}><%= dept %></option>
                              <% end %>
                            </select>
                          </div>
                          <div class="flex items-end">
                            <button type="button" phx-click="remove_mapping" phx-value-index={index} class="text-red-600 hover:text-red-800">
                              <i class="fas fa-trash"></i> Entfernen
                            </button>
                          </div>
                        </div>
                        <div class="mt-4">
                          <label class="block text-sm font-medium text-gray-700">Beschreibung</label>
                          <input 
                            type="text" 
                            name="department_mappings[][description]" 
                            value={mapping[:description] || ""}
                            class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                            placeholder="z.B. Strategische Vorgaben zu Verordnungsstandards (Input); Compliance-Berichte (Output)"
                          />
                        </div>
                      </div>
                    <% end %>
                    
                    <button type="button" phx-click="add_mapping" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">
                      <i class="fas fa-plus"></i> Abteilungsmapping hinzufügen
                    </button>
                  </div>
                </div>

                <!-- Mermaid Diagrams -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Prozessdiagramme</h2>
                  
                  <div class="space-y-6">
                    <div>
                      <label for="flowchart" class="block text-sm font-medium text-gray-700">Flowchart (Mermaid)</label>
                      <textarea 
                        name="flowchart" 
                        id="flowchart" 
                        rows="8"
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm font-mono text-sm"
                        placeholder="flowchart TD
    A[Start] --> B[Schritt 1]
    B --> C[Schritt 2]
    C --> D[Ende]"
                      >{@form_data[:flowchart] || ""}</textarea>
                      <p class="mt-1 text-sm text-gray-500">Verwenden Sie <a href="https://mermaid.live/" target="_blank" class="text-blue-600">Mermaid-Syntax</a> für Flowcharts</p>
                    </div>

                    <div>
                      <label for="sequence_diagram" class="block text-sm font-medium text-gray-700">Sequenzdiagramm (Mermaid)</label>
                      <textarea 
                        name="sequence_diagram" 
                        id="sequence_diagram" 
                        rows="8"
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm font-mono text-sm"
                        placeholder="sequenceDiagram
    participant A as Abteilung A
    participant B as Abteilung B
    A->>B: Nachricht 1
    B-->>A: Antwort 1"
                      >{@form_data[:sequence_diagram] || ""}</textarea>
                    </div>
                  </div>
                </div>

                <!-- Process Steps -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Prozessschritte</h2>
                  
                  <div id="process-steps" phx-hook="ProcessSteps">
                    <%= for {step, index} <- Enum.with_index(@form_data[:process_steps] || []) do %>
                      <div class="step-item border border-gray-200 rounded-lg p-4 mb-4" data-index={index}>
                        <div class="flex justify-between items-start mb-2">
                          <h4 class="text-lg font-medium text-gray-900">Schritt <%= index + 1 %></h4>
                          <button type="button" phx-click="remove_step" phx-value-index={index} class="text-red-600 hover:text-red-800">
                            <i class="fas fa-trash"></i>
                          </button>
                        </div>
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-2">
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Titel</label>
                            <input 
                              type="text" 
                              name="process_steps[][title]" 
                              value={step[:title] || ""}
                              class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                              placeholder="z.B. Verordnung prüfen"
                            />
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Verantwortliche Abteilung</label>
                            <select name="process_steps[][department]" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                              <option value="">Bitte wählen...</option>
                              <%= for dept <- @departments do %>
                                <option value={dept} selected={step[:department] == dept}><%= dept %></option>
                              <% end %>
                            </select>
                          </div>
                        </div>
                        <div class="mt-4">
                          <label class="block text-sm font-medium text-gray-700">Beschreibung</label>
                          <textarea 
                            name="process_steps[][description]" 
                            rows="3"
                            class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                            placeholder="Detaillierte Beschreibung des Schritts..."
                          >{step[:description] || ""}</textarea>
                        </div>
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-3 mt-4">
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Dauer (Stunden)</label>
                            <input 
                              type="number" 
                              name="process_steps[][duration]" 
                              value={step[:duration] || ""}
                              class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                              placeholder="2"
                            />
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Priorität</label>
                            <select name="process_steps[][priority]" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                              <option value="">Bitte wählen...</option>
                              <option value="low" selected={step[:priority] == "low"}>Niedrig</option>
                              <option value="medium" selected={step[:priority] == "medium"}>Mittel</option>
                              <option value="high" selected={step[:priority] == "high"}>Hoch</option>
                            </select>
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700">Abhängigkeiten</label>
                            <input 
                              type="text" 
                              name="process_steps[][dependencies]" 
                              value={step[:dependencies] || ""}
                              class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                              placeholder="z.B. Schritt 1, externe Genehmigung"
                            />
                          </div>
                        </div>
                      </div>
                    <% end %>
                    
                    <button type="button" phx-click="add_step" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">
                      <i class="fas fa-plus"></i> Prozessschritt hinzufügen
                    </button>
                  </div>
                </div>

                <!-- Metadata -->
                <div class="border-b border-gray-200 pb-8">
                  <h2 class="text-xl font-semibold text-gray-900 mb-4">Metadaten</h2>
                  
                  <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
                    <div>
                      <label for="wait_times" class="block text-sm font-medium text-gray-700">Wartezeiten</label>
                      <textarea 
                        name="wait_times" 
                        id="wait_times" 
                        rows="3"
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="z.B. Typisch 1-7 Tage für HA-Unterschrift"
                      >{@form_data[:wait_times] || ""}</textarea>
                    </div>

                    <div>
                      <label for="dependencies" class="block text-sm font-medium text-gray-700">Abhängigkeiten</label>
                      <textarea 
                        name="dependencies" 
                        id="dependencies" 
                        rows="3"
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="z.B. Warten auf Bedarfsabklärung (RAI-HC) oder Eintritt"
                      >{@form_data[:dependencies] || ""}</textarea>
                    </div>

                    <div>
                      <label for="blockers" class="block text-sm font-medium text-gray-700">Blockierungen</label>
                      <textarea 
                        name="blockers" 
                        id="blockers" 
                        rows="3"
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="z.B. Verua-Updates blockieren Pflege"
                      >{@form_data[:blockers] || ""}</textarea>
                    </div>

                    <div>
                      <label for="order" class="block text-sm font-medium text-gray-700">Reihenfolge</label>
                      <input 
                        type="number" 
                        name="order" 
                        id="order" 
                        value={@form_data[:order] || ""}
                        class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="1"
                      />
                    </div>
                  </div>
                </div>

                <!-- Actions -->
                <div class="flex justify-end space-x-4">
                  <button type="button" phx-click="preview" class="bg-gray-600 text-white px-6 py-2 rounded-md hover:bg-gray-700">
                    <i class="fas fa-eye"></i> Vorschau
                  </button>
                  <button type="button" phx-click="save_draft" class="bg-yellow-600 text-white px-6 py-2 rounded-md hover:bg-yellow-700">
                    <i class="fas fa-save"></i> Entwurf speichern
                  </button>
                  <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">
                    <i class="fas fa-check"></i> Prozess erstellen
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </main>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    form_data = %{
      title: "",
      slug: "",
      page_type: "",
      status: "draft",
      description: "",
      overview: "",
      department_mappings: [],
      flowchart: "",
      sequence_diagram: "",
      process_steps: [],
      wait_times: "",
      dependencies: "",
      blockers: "",
      order: 1
    }

    assigns = %{
      form_data: form_data,
      departments: @departments,
      process_types: @process_types,
      statuses: @statuses,
      templates: ProcessTemplates.get_templates()
    }

    {:ok, assign(socket, assigns)}
  end

  def handle_event("add_mapping", _params, socket) do
    current_mappings = socket.assigns.form_data[:department_mappings] || []
    new_mapping = %{from: "", to: "", description: ""}
    updated_mappings = current_mappings ++ [new_mapping]
    
    form_data = Map.put(socket.assigns.form_data, :department_mappings, updated_mappings)
    {:noreply, assign(socket, form_data: form_data)}
  end

  def handle_event("remove_mapping", %{"index" => index}, socket) do
    index = String.to_integer(index)
    current_mappings = socket.assigns.form_data[:department_mappings] || []
    updated_mappings = List.delete_at(current_mappings, index)
    
    form_data = Map.put(socket.assigns.form_data, :department_mappings, updated_mappings)
    {:noreply, assign(socket, form_data: form_data)}
  end

  def handle_event("add_step", _params, socket) do
    current_steps = socket.assigns.form_data[:process_steps] || []
    new_step = %{title: "", department: "", description: "", duration: "", priority: "", dependencies: ""}
    updated_steps = current_steps ++ [new_step]
    
    form_data = Map.put(socket.assigns.form_data, :process_steps, updated_steps)
    {:noreply, assign(socket, form_data: form_data)}
  end

  def handle_event("remove_step", %{"index" => index}, socket) do
    index = String.to_integer(index)
    current_steps = socket.assigns.form_data[:process_steps] || []
    updated_steps = List.delete_at(current_steps, index)
    
    form_data = Map.put(socket.assigns.form_data, :process_steps, updated_steps)
    {:noreply, assign(socket, form_data: form_data)}
  end

  def handle_event("save_process", params, socket) do
    # Process the form data and create the page
    page_attrs = build_page_attrs(params)
    
    case Page.create(page_attrs) do
      {:ok, page} ->
        socket = 
          socket
          |> put_flash(:info, "Prozess erfolgreich erstellt!")
          |> redirect(to: ~p"/pages/#{page.slug}")
        {:noreply, socket}
      
      {:error, changeset} ->
        socket = put_flash(socket, :error, "Fehler beim Erstellen des Prozesses: #{inspect(changeset.errors)}")
        {:noreply, socket}
    end
  end

  def handle_event("save_draft", params, socket) do
    page_attrs = build_page_attrs(params) |> Map.put(:status, "draft")
    
    case Page.create(page_attrs) do
      {:ok, _page} ->
        socket = put_flash(socket, :info, "Entwurf gespeichert!")
        {:noreply, socket}
      
      {:error, changeset} ->
        socket = put_flash(socket, :error, "Fehler beim Speichern: #{inspect(changeset.errors)}")
        {:noreply, socket}
    end
  end

  def handle_event("preview", _params, socket) do
    # TODO: Implement preview functionality
    socket = put_flash(socket, :info, "Vorschau-Funktion wird implementiert...")
    {:noreply, socket}
  end

  def handle_event("load_template", %{"template-id" => template_id}, socket) do
    case ProcessTemplates.apply_template(template_id) do
      {:ok, template_data} ->
        form_data = Map.merge(socket.assigns.form_data, template_data)
        socket = put_flash(socket, :info, "Vorlage geladen: #{template_data.title}")
        {:noreply, assign(socket, form_data: form_data)}
      
      {:error, reason} ->
        socket = put_flash(socket, :error, "Fehler beim Laden der Vorlage: #{reason}")
        {:noreply, socket}
    end
  end

  def handle_event("clear_template", _params, socket) do
    form_data = %{
      title: "",
      slug: "",
      page_type: "",
      status: "draft",
      description: "",
      overview: "",
      department_mappings: [],
      flowchart: "",
      sequence_diagram: "",
      process_steps: [],
      wait_times: "",
      dependencies: "",
      blockers: "",
      order: 1
    }
    
    socket = put_flash(socket, :info, "Formular zurückgesetzt")
    {:noreply, assign(socket, form_data: form_data)}
  end

  defp build_page_attrs(params) do
    # Build the content from all the form data
    content = build_content(params)
    
    %{
      title: params["title"],
      slug: params["slug"],
      page_type: params["page_type"],
      status: params["status"] || "draft",
      description: params["description"],
      content: content,
      order: String.to_integer(params["order"] || "1"),
      metadata: %{
        department_mappings: parse_department_mappings(params),
        process_steps: parse_process_steps(params),
        wait_times: params["wait_times"],
        dependencies: params["dependencies"],
        blockers: params["blockers"],
        flowchart: params["flowchart"],
        sequence_diagram: params["sequence_diagram"]
      }
    }
  end

  defp build_content(params) do
    """
    <h2>Prozessübersicht</h2>
    <p>#{params["overview"]}</p>
    
    <h3>Abteilungsmapping</h3>
    #{build_department_mappings_html(parse_department_mappings(params))}
    
    <h3>Prozessdiagramme</h3>
    #{build_diagrams_html(params)}
    
    <h3>Prozessschritte</h3>
    #{build_process_steps_html(parse_process_steps(params))}
    
    <h3>Metadaten</h3>
    #{build_metadata_html(params)}
    """
  end

  defp parse_department_mappings(params) do
    mappings = params["department_mappings"] || []
    Enum.map(mappings, fn mapping ->
      %{
        from: mapping["from"],
        to: mapping["to"],
        description: mapping["description"]
      }
    end)
  end

  defp parse_process_steps(params) do
    steps = params["process_steps"] || []
    Enum.map(steps, fn step ->
      %{
        title: step["title"],
        department: step["department"],
        description: step["description"],
        duration: step["duration"],
        priority: step["priority"],
        dependencies: step["dependencies"]
      }
    end)
  end

  defp build_department_mappings_html(mappings) do
    if Enum.empty?(mappings) do
      "<p>Keine Abteilungsmappings definiert.</p>"
    else
      mappings_html = Enum.map(mappings, fn mapping ->
        """
        <div class="mapping-item">
          <strong>#{mapping.from} → #{mapping.to}:</strong> #{mapping.description}
        </div>
        """
      end)
      "<div class=\"mapping-grid\">#{Enum.join(mappings_html, "")}</div>"
    end
  end

  defp build_diagrams_html(params) do
    diagrams = []
    
    if params["flowchart"] && params["flowchart"] != "" do
      diagrams = diagrams ++ ["""
      <h4>Flowchart</h4>
      <div class="mermaid">
      #{params["flowchart"]}
      </div>
      """]
    end
    
    if params["sequence_diagram"] && params["sequence_diagram"] != "" do
      diagrams = diagrams ++ ["""
      <h4>Sequenzdiagramm</h4>
      <div class="mermaid">
      #{params["sequence_diagram"]}
      </div>
      """]
    end
    
    if Enum.empty?(diagrams) do
      "<p>Keine Diagramme definiert.</p>"
    else
      Enum.join(diagrams, "")
    end
  end

  defp build_process_steps_html(steps) do
    if Enum.empty?(steps) do
      "<p>Keine Prozessschritte definiert.</p>"
    else
      steps_html = Enum.with_index(steps, 1) |> Enum.map(fn {step, index} ->
        """
        <div class="step-item">
          <h4>Schritt #{index}: #{step.title}</h4>
          <p><strong>Abteilung:</strong> #{step.department}</p>
          <p><strong>Beschreibung:</strong> #{step.description}</p>
          <p><strong>Dauer:</strong> #{step.duration} Stunden</p>
          <p><strong>Priorität:</strong> #{step.priority}</p>
          <p><strong>Abhängigkeiten:</strong> #{step.dependencies}</p>
        </div>
        """
      end)
      "<div class=\"process-steps\">#{Enum.join(steps_html, "")}</div>"
    end
  end

  defp build_metadata_html(params) do
    metadata = []
    
    if params["wait_times"] && params["wait_times"] != "" do
      metadata = metadata ++ ["<p><strong>Wartezeiten:</strong> #{params["wait_times"]}</p>"]
    end
    
    if params["dependencies"] && params["dependencies"] != "" do
      metadata = metadata ++ ["<p><strong>Abhängigkeiten:</strong> #{params["dependencies"]}</p>"]
    end
    
    if params["blockers"] && params["blockers"] != "" do
      metadata = metadata ++ ["<p><strong>Blockierungen:</strong> #{params["blockers"]}</p>"]
    end
    
    if Enum.empty?(metadata) do
      "<p>Keine Metadaten definiert.</p>"
    else
      Enum.join(metadata, "")
    end
  end
end
