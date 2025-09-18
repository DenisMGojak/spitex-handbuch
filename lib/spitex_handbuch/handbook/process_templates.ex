defmodule SpitexHandbuch.Handbook.ProcessTemplates do
  @moduledoc """
  Process templates based on existing handbook processes
  """

  def get_templates do
    [
      %{
        id: "ablauf-verordnung",
        name: "Ablauf-Verordnung",
        description: "Standardprozess für Verordnungsabläufe mit interRAI HC",
        category: "process",
        template: %{
          title: "Ablauf-Verordnung",
          page_type: "process",
          status: "draft",
          description: "Verfahren und Abläufe in der Spitex Bemeda Organisation",
          overview: "Dieser Prozess regelt den Ablauf der Spitex-Verordnung (SVO), von der Bestätigung bis zur Umsetzung, inklusive Bedarfsabklärung (interRAI HC), Stundenausrechnen, Pflegeplanung und Evaluation. Er stellt Einhaltung von KLV und interRAI-Standards sicher.",
          department_mappings: [
            %{
              from: "Strategisch",
              to: "Administration", 
              description: "Strategische Vorgaben zu Verordnungsstandards (Input); Compliance-Berichte (Output)"
            },
            %{
              from: "Administration",
              to: "Finanzen",
              description: "Dokumentierte Verordnungen für Rechnungsprüfung (Input); Budgetanpassungen (Output)"
            },
            %{
              from: "HR",
              to: "Pflege",
              description: "Schulungspläne zu Verordnungsprozessen (Input); Qualifizierte Pflegekräfte (Output)"
            }
          ],
          flowchart: """
          flowchart TD
              A[Verordnung erhalten] --> B[Verordnung prüfen]
              B --> C{Verordnung vollständig?}
              C -->|Ja| D[interRAI HC durchführen]
              C -->|Nein| E[Unvollständige Verordnung zurückgeben]
              D --> F[Stunden berechnen]
              F --> G[Pflegeplan erstellen]
              G --> H[Evaluation planen]
          """,
          sequence_diagram: """
          sequenceDiagram
              participant HA as Hausarzt
              participant Admin as Administration
              participant Pflege as Pflege
              participant Fin as Finanzen
              
              HA->>Admin: Verordnung senden
              Admin->>Admin: Verordnung prüfen
              Admin->>Pflege: interRAI HC beauftragen
              Pflege->>Admin: RAI-Daten übermitteln
              Admin->>Fin: Budget prüfen
              Fin->>Admin: Budget bestätigen
              Admin->>Pflege: Pflegeplan erstellen
          """,
          process_steps: [
            %{
              title: "Verordnung prüfen",
              department: "Administration",
              description: "Vollständigkeit und Richtigkeit der Verordnung prüfen",
              duration: "1",
              priority: "high",
              dependencies: "Verordnung vom Hausarzt"
            },
            %{
              title: "interRAI HC durchführen",
              department: "Pflege", 
              description: "Bedarfsabklärung nach interRAI HC Standards",
              duration: "4",
              priority: "high",
              dependencies: "Verordnung bestätigt"
            },
            %{
              title: "Stunden berechnen",
              department: "Administration",
              description: "Pflegestunden basierend auf RAI-Daten berechnen",
              duration: "2",
              priority: "medium",
              dependencies: "interRAI HC abgeschlossen"
            }
          ],
          wait_times: "Typisch 1-7 Tage für HA-Unterschrift",
          dependencies: "Warten auf Bedarfsabklärung (RAI-HC) oder Eintritt",
          blockers: "Verua-Updates blockieren Pflege"
        }
      },
      %{
        id: "hygiene",
        name: "Hygiene",
        description: "Hygienevorschriften und -maßnahmen",
        category: "procedure",
        template: %{
          title: "Hygiene",
          page_type: "procedure",
          status: "draft",
          description: "Hygienevorschriften und -maßnahmen",
          overview: "Wichtige Hygienevorschriften und -maßnahmen für die Pflege. Dieser Prozess stellt sicher, dass alle Hygienestandards eingehalten werden.",
          department_mappings: [
            %{
              from: "HR",
              to: "Pflege",
              description: "Hygieneschulungen (Input); Geschulte Mitarbeiter (Output)"
            },
            %{
              from: "Administration",
              to: "Pflege",
              description: "Hygienevorschriften (Input); Compliance-Berichte (Output)"
            }
          ],
          flowchart: """
          flowchart TD
              A[Hygienevorschrift] --> B[Schulung durchführen]
              B --> C[Maßnahmen umsetzen]
              C --> D[Compliance prüfen]
              D --> E[Bericht erstellen]
          """,
          process_steps: [
            %{
              title: "Hygieneschulung",
              department: "HR",
              description: "Mitarbeiter in Hygienestandards schulen",
              duration: "2",
              priority: "high",
              dependencies: "Neue Vorschriften"
            },
            %{
              title: "Maßnahmen umsetzen",
              department: "Pflege",
              description: "Hygienemaßnahmen in der Praxis umsetzen",
              duration: "1",
              priority: "high",
              dependencies: "Schulung abgeschlossen"
            }
          ],
          wait_times: "Schulung alle 6 Monate",
          dependencies: "Aktuelle Hygienevorschriften",
          blockers: "Fehlende Schulungsressourcen"
        }
      },
      %{
        id: "pflegeplanung",
        name: "Pflegeplanung",
        description: "Individuelle Pflegeplanung",
        category: "process",
        template: %{
          title: "Pflegeplanung",
          page_type: "process",
          status: "draft",
          description: "Individuelle Pflegeplanung",
          overview: "Erstellung und Durchführung individueller Pflegepläne basierend auf interRAI HC Daten und Verordnungen.",
          department_mappings: [
            %{
              from: "Administration",
              to: "Pflege",
              description: "Patientendaten (Input); Pflegepläne (Output)"
            },
            %{
              from: "Pflege",
              to: "Administration",
              description: "Pflegepläne (Input); Dokumentation (Output)"
            }
          ],
          flowchart: """
          flowchart TD
              A[Patientendaten] --> B[Assessment durchführen]
              B --> C[Pflegediagnosen erstellen]
              C --> D[Ziele definieren]
              D --> E[Maßnahmen planen]
              E --> F[Plan dokumentieren]
          """,
          process_steps: [
            %{
              title: "Assessment durchführen",
              department: "Pflege",
              description: "Umfassende Bewertung der Patientensituation",
              duration: "3",
              priority: "high",
              dependencies: "Patientendaten verfügbar"
            },
            %{
              title: "Pflegediagnosen erstellen",
              department: "Pflege",
              description: "Pflegediagnosen basierend auf Assessment erstellen",
              duration: "2",
              priority: "high",
              dependencies: "Assessment abgeschlossen"
            },
            %{
              title: "Plan dokumentieren",
              department: "Administration",
              description: "Pflegeplan in Verua dokumentieren",
              duration: "1",
              priority: "medium",
              dependencies: "Pflegeplan erstellt"
            }
          ],
          wait_times: "Assessment alle 6 Monate",
          dependencies: "interRAI HC Daten, Verordnungen",
          blockers: "Unvollständige Patientendaten"
        }
      },
      %{
        id: "neue-klienten",
        name: "Neue Klienten",
        description: "Aufnahmeverfahren für neue Klienten",
        category: "process",
        template: %{
          title: "Neue Klienten",
          page_type: "process",
          status: "draft",
          description: "Aufnahmeverfahren für neue Klienten",
          overview: "Erfassung und Aufnahme neuer Klienten in das Spitex-System mit allen notwendigen Dokumentationen.",
          department_mappings: [
            %{
              from: "Marketing",
              to: "Administration",
              description: "Kontaktdaten (Input); Erfasste Klienten (Output)"
            },
            %{
              from: "Administration",
              to: "Pflege",
              description: "Klientendaten (Input); Pflegeaufträge (Output)"
            }
          ],
          flowchart: """
          flowchart TD
              A[Kontakt erhalten] --> B[Daten erfassen]
              B --> C[Verua eintragen]
              C --> D[Unterlagen sammeln]
              D --> E[Pflegeauftrag erstellen]
          """,
          process_steps: [
            %{
              title: "Daten erfassen",
              department: "Administration",
              description: "Grunddaten des neuen Klienten erfassen",
              duration: "1",
              priority: "high",
              dependencies: "Kontakt vom Klienten"
            },
            %{
              title: "Verua eintragen",
              department: "Administration",
              description: "Klient in Verua-System eintragen",
              duration: "1",
              priority: "high",
              dependencies: "Daten erfasst"
            },
            %{
              title: "Pflegeauftrag erstellen",
              department: "Pflege",
              description: "Ersten Pflegeauftrag für neuen Klienten erstellen",
              duration: "2",
              priority: "medium",
              dependencies: "Klient in Verua"
            }
          ],
          wait_times: "Sofortige Bearbeitung",
          dependencies: "Kontaktdaten, Geburtsdatum",
          blockers: "Unvollständige Kontaktdaten"
        }
      }
    ]
  end

  def get_template(id) do
    get_templates()
    |> Enum.find(fn template -> template.id == id end)
  end

  def get_templates_by_category(category) do
    get_templates()
    |> Enum.filter(fn template -> template.category == category end)
  end

  def apply_template(template_id, custom_data \\ %{}) do
    case get_template(template_id) do
      nil -> {:error, "Template not found"}
      template -> 
        base_data = template.template
        merged_data = Map.merge(base_data, custom_data)
        {:ok, merged_data}
    end
  end
end
