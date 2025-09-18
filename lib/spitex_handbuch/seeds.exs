# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     SpitexHandbuch.Repo.insert!(%SpitexHandbuch.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias SpitexHandbuch.Handbook.Page
alias SpitexHandbuch.Domain

# Create sample pages
pages = [
  %{
    title: "Ablauf-Verordnung",
    slug: "ablauf-verordnung",
    content: """
    <h2>Verfahren und Abläufe</h2>
    <p>Diese Seite beschreibt die wichtigsten Verfahren und Abläufe in der Spitex Bemeda Organisation.</p>

    <h3>1. Aufnahmeverfahren</h3>
    <p>Das Aufnahmeverfahren umfasst folgende Schritte:</p>
    <ul>
      <li>Erstkontakt und Bedarfsabklärung</li>
      <li>Medizinische Einschätzung</li>
      <li>Pflegeplanung</li>
      <li>Vertragsabschluss</li>
    </ul>

    <h3>2. Qualitätssicherung</h3>
    <p>Regelmäßige Überprüfung und Anpassung der Pflegeprozesse.</p>
    """,
    description: "Verfahren und Abläufe in der Spitex Bemeda Organisation",
    page_type: "process",
    status: "published",
    order: 1
  },
  %{
    title: "Hygiene",
    slug: "hygiene",
    content: """
    <h2>Hygienevorschriften</h2>
    <p>Wichtige Hygienevorschriften und -maßnahmen für die Pflege.</p>

    <h3>Händedesinfektion</h3>
    <p>Vor und nach jedem Patientenkontakt ist eine Händedesinfektion durchzuführen.</p>

    <h3>Schutzausrüstung</h3>
    <p>Verwendung der entsprechenden Schutzausrüstung je nach Situation.</p>
    """,
    description: "Hygienevorschriften und -maßnahmen",
    page_type: "process",
    status: "published",
    order: 2
  },
  %{
    title: "Pflegeplanung",
    slug: "pflegeplanung",
    content: """
    <h2>Individuelle Pflegeplanung</h2>
    <p>Erstellung und Durchführung individueller Pflegepläne.</p>

    <h3>Assessment</h3>
    <p>Umfassende Einschätzung des Pflegebedarfs.</p>

    <h3>Planung</h3>
    <p>Entwicklung eines maßgeschneiderten Pflegeplans.</p>
    """,
    description: "Individuelle Pflegeplanung",
    page_type: "process",
    status: "published",
    order: 3
  },
  %{
    title: "Neue Klienten",
    slug: "neue-klienten",
    content: """
    <h2>Aufnahmeverfahren für neue Klienten</h2>
    <p>Schritt-für-Schritt Anleitung für die Aufnahme neuer Klienten.</p>

    <h3>Erstkontakt</h3>
    <p>Erstes Gespräch und Bedarfsabklärung.</p>

    <h3>Dokumentation</h3>
    <p>Vollständige Dokumentation aller relevanten Informationen.</p>
    """,
    description: "Aufnahmeverfahren für neue Klienten",
    page_type: "process",
    status: "published",
    order: 4
  }
]

# Insert pages
Enum.each(pages, fn page_attrs ->
  case Ash.create(Page, page_attrs, domain: Domain) do
    {:ok, page} ->
      IO.puts("Created page: #{page.title}")
    {:error, changeset} ->
      IO.puts("Error creating page: #{inspect(changeset.errors)}")
  end
end)
