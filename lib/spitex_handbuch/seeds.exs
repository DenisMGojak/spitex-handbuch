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
    <div class="process-content">
      <section id="process-header">
        <div class="process-header-info">
          <div class="process-title-section">
            <span class="process-number">P-002</span>
            <h2>Prozess: Ablauf Verordnung</h2>
            <span class="approval-status approved">✓ Genehmigt</span>
          </div>
        </div>
      </section>

      <section id="overview">
        <h3>Übersicht</h3>
        <p>Dieser Prozess beschreibt den standardisierten Ablauf für die Bearbeitung von Verordnungen in der Spitex Bemeda Organisation.</p>

        <h4>Ziel des Prozesses</h4>
        <ul>
          <li>Einheitliche Bearbeitung aller eingehenden Verordnungen</li>
          <li>Qualitätssicherung und Compliance</li>
          <li>Effiziente Ressourcennutzung</li>
          <li>Kundenzufriedenheit sicherstellen</li>
        </ul>
      </section>

      <section id="process-steps">
        <h3>Prozessschritte</h3>

        <div class="step">
          <h4>1. Verordnung empfangen</h4>
          <p><strong>Verantwortlich:</strong> Administration</p>
          <p><strong>Beschreibung:</strong> Eingehende Verordnungen werden entgegengenommen und erste Prüfung durchgeführt.</p>
          <ul>
            <li>Vollständigkeitsprüfung der Unterlagen</li>
            <li>Verordnungsdatum und Gültigkeit prüfen</li>
            <li>Kontaktdaten des Klienten verifizieren</li>
          </ul>
        </div>

        <div class="step">
          <h4>2. Medizinische Bewertung</h4>
          <p><strong>Verantwortlich:</strong> Pflegeleitung</p>
          <p><strong>Beschreibung:</strong> Fachliche Bewertung der verordneten Leistungen.</p>
          <ul>
            <li>Medizinische Indikation prüfen</li>
            <li>Pflegebedarf einschätzen</li>
            <li>Ressourcenplanung initiieren</li>
          </ul>
        </div>

        <div class="step">
          <h4>3. Pflegeplanung erstellen</h4>
          <p><strong>Verantwortlich:</strong> Pflegefachperson</p>
          <p><strong>Beschreibung:</strong> Individueller Pflegeplan wird erstellt.</p>
          <ul>
            <li>Assessment durchführen</li>
            <li>Pflegeziele definieren</li>
            <li>Maßnahmen festlegen</li>
            <li>Zeitplan erstellen</li>
          </ul>
        </div>

        <div class="step">
          <h4>4. Umsetzung und Monitoring</h4>
          <p><strong>Verantwortlich:</strong> Pflegeteam</p>
          <p><strong>Beschreibung:</strong> Durchführung der geplanten Pflegemaßnahmen mit kontinuierlicher Überwachung.</p>
          <ul>
            <li>Pflegemaßnahmen umsetzen</li>
            <li>Dokumentation führen</li>
            <li>Fortschritte überwachen</li>
            <li>Bei Bedarf Anpassungen vornehmen</li>
          </ul>
        </div>
      </section>

      <section id="quality-control">
        <h3>Qualitätskontrolle</h3>
        <p>Regelmäßige Überprüfung der Prozessqualität durch:</p>
        <ul>
          <li>Monatliche Auswertung der Verordnungsbearbeitung</li>
          <li>Kundenfeedback-Analyse</li>
          <li>Interne Audits</li>
          <li>Kontinuierliche Verbesserung</li>
        </ul>
      </section>
    </div>
    """,
    description: "Standardisierter Ablauf für die Bearbeitung von Verordnungen",
    page_type: "process",
    status: "published",
    order: 1
  },
  %{
    title: "Hygiene und Infektionsprävention",
    slug: "hygiene",
    content: """
    <div class="process-content">
      <section id="process-header">
        <div class="process-header-info">
          <div class="process-title-section">
            <span class="process-number">P-001</span>
            <h2>Prozess: Hygiene und Infektionsprävention</h2>
            <span class="approval-status approved">✓ Genehmigt</span>
          </div>
        </div>
      </section>

      <section id="overview">
        <h3>Übersicht</h3>
        <p>Dieser Prozess definiert die Hygienestandards und Infektionspräventionsmaßnahmen für alle Mitarbeitenden der Spitex Bemeda.</p>

        <div class="info-box warning">
          <h4>⚠️ Wichtiger Hinweis</h4>
          <p>Die Einhaltung der Hygienemaßnahmen ist gesetzlich vorgeschrieben und für den Schutz aller Beteiligten unerlässlich.</p>
        </div>
      </section>

      <section id="hand-hygiene">
        <h3>Händehygiene</h3>

        <h4>Händedesinfektion - Die 5 Momente</h4>
        <ol>
          <li><strong>Vor Patientenkontakt</strong> - Schutz des Patienten vor Keimen der Hände</li>
          <li><strong>Vor aseptischen Tätigkeiten</strong> - Schutz des Patienten vor gefährlichen Keimen</li>
          <li><strong>Nach Kontakt mit potentiell infektiösem Material</strong> - Schutz der Pflegeperson und der Umgebung</li>
          <li><strong>Nach Patientenkontakt</strong> - Schutz der Pflegeperson und der Umgebung</li>
          <li><strong>Nach Kontakt mit der Patientenumgebung</strong> - Schutz der Pflegeperson und der Umgebung</li>
        </ol>

        <h4>Durchführung der Händedesinfektion</h4>
        <ol>
          <li>3-5 ml Desinfektionsmittel in die trockenen Handflächen geben</li>
          <li>Handfläche an Handfläche reiben</li>
          <li>Rechte Handfläche über linken Handrücken, Finger verschränkt (und umgekehrt)</li>
          <li>Handfläche an Handfläche, Finger verschränkt</li>
          <li>Außenseite der Finger an gegenüberliegende Handfläche, Finger verhakt</li>
          <li>Daumen der linken Hand rotierend in der rechten Handfläche (und umgekehrt)</li>
          <li>Fingerspitzen der rechten Hand rotierend in der linken Handfläche (und umgekehrt)</li>
        </ol>

        <p><strong>Einwirkzeit:</strong> Mindestens 30 Sekunden bis die Hände vollständig trocken sind.</p>
      </section>

      <section id="ppe">
        <h3>Persönliche Schutzausrüstung (PSA)</h3>

        <h4>Handschuhe</h4>
        <ul>
          <li><strong>Einmalhandschuhe:</strong> Bei direktem Kontakt mit Körperflüssigkeiten, kontaminierten Materialien</li>
          <li><strong>Sterile Handschuhe:</strong> Bei sterilen Eingriffen</li>
          <li><strong>Wechsel:</strong> Nach jedem Patienten, bei Beschädigung, nach 30 Minuten Tragezeit</li>
        </ul>

        <h4>Schutzkleidung</h4>
        <ul>
          <li><strong>Schürze/Kittel:</strong> Bei Gefahr der Kontamination der Arbeitskleidung</li>
          <li><strong>Schutzbrille:</strong> Bei Spritzgefahr</li>
          <li><strong>Mund-Nasen-Schutz:</strong> Bei Tröpfchenübertragung oder auf Anweisung</li>
        </ul>
      </section>

      <section id="waste-management">
        <h3>Abfallentsorgung</h3>

        <h4>Kategorien</h4>
        <ul>
          <li><strong>Infektiöser Abfall (Typ A):</strong> Gelber Sack - Verbände, Spritzen, kontaminierte Materialien</li>
          <li><strong>Pharmazeutischer Abfall (Typ B):</strong> Blaue Behälter - Medikamente</li>
          <li><strong>Scharfe Gegenstände:</strong> Stichsichere Behälter - Kanülen, Skalpelle</li>
          <li><strong>Haushaltsabfall:</strong> Normaler Müll - nicht kontaminierte Materialien</li>
        </ul>
      </section>

      <section id="cleaning-disinfection">
        <h3>Reinigung und Desinfektion</h3>

        <h4>Flächendesinfektion</h4>
        <ul>
          <li><strong>Patientennahe Flächen:</strong> Nach jedem Patienten</li>
          <li><strong>Arbeitsflächen:</strong> Bei sichtbarer Kontamination, mindestens täglich</li>
          <li><strong>Medizinische Geräte:</strong> Nach jeder Anwendung gemäß Herstellerangaben</li>
        </ul>

        <h4>Instrumentenaufbereitung</h4>
        <ol>
          <li><strong>Vorreinigung:</strong> Grobe Verschmutzung entfernen</li>
          <li><strong>Reinigung:</strong> Gründliche Reinigung mit Reinigungslösung</li>
          <li><strong>Desinfektion:</strong> Instrumentendesinfektion</li>
          <li><strong>Sterilisation:</strong> Bei kritischen Instrumenten</li>
        </ol>
      </section>

      <section id="isolation-precautions">
        <h3>Isolationsmaßnahmen</h3>

        <h4>Standardhygiene</h4>
        <p>Gilt für alle Patienten unabhängig vom Infektionsstatus.</p>

        <h4>Kontaktisolation</h4>
        <p>Bei multiresistenten Erregern (MRSA, VRE, ESBL, etc.)</p>
        <ul>
          <li>Einzelzimmer bevorzugt</li>
          <li>Handschuhe und Kittel bei Patientenkontakt</li>
          <li>Händedesinfektion vor und nach Kontakt</li>
        </ul>

        <h4>Tröpfchenisolation</h4>
        <p>Bei Erregern mit Tröpfchenübertragung</p>
        <ul>
          <li>Mund-Nasen-Schutz bei Patientennähe (&lt; 1m)</li>
          <li>Händedesinfektion</li>
        </ul>
      </section>

      <section id="outbreak-management">
        <h3>Ausbruchsmanagement</h3>

        <h4>Bei Verdacht auf nosokomialen Ausbruch</h4>
        <ol>
          <li><strong>Sofortige Meldung</strong> an die Pflegeleitung</li>
          <li><strong>Isolationsmaßnahmen</strong> verstärken</li>
          <li><strong>Dokumentation</strong> aller Fälle</li>
          <li><strong>Hygienemaßnahmen</strong> intensivieren</li>
          <li><strong>Information</strong> aller beteiligten Personen</li>
        </ol>
      </section>

      <section id="training">
        <h3>Schulung und Weiterbildung</h3>

        <ul>
          <li><strong>Einführungsschulung:</strong> Für alle neuen Mitarbeitenden</li>
          <li><strong>Jährliche Auffrischung:</strong> Obligatorisch für alle</li>
          <li><strong>Spezialschulungen:</strong> Bei neuen Erregern oder Verfahren</li>
          <li><strong>Praktische Übungen:</strong> Händedesinfektion, PSA-Anlegen</li>
        </ul>
      </section>
    </div>
    """,
    description: "Hygienestandards und Infektionspräventionsmaßnahmen",
    page_type: "process",
    status: "published",
    order: 2
  },
  %{
    title: "Pflegeplanung",
    slug: "pflegeplanung",
    content: """
    <div class="process-content">
      <section id="process-header">
        <div class="process-header-info">
          <div class="process-title-section">
            <span class="process-number">P-003</span>
            <h2>Prozess: Pflegeplanung</h2>
            <span class="approval-status approved">✓ Genehmigt</span>
          </div>
        </div>
      </section>

      <section id="overview">
        <h3>Übersicht</h3>
        <p>Die Pflegeplanung ist ein systematischer Prozess zur Identifikation von Pflegeproblemen und der Planung von Pflegemaßnahmen zur Erreichung definierter Pflegeziele.</p>

        <h4>Ziele der Pflegeplanung</h4>
        <ul>
          <li>Individuelle, bedarfsgerechte Pflege sicherstellen</li>
          <li>Qualität und Kontinuität der Pflege gewährleisten</li>
          <li>Systematische Dokumentation der Pflegeprozesse</li>
          <li>Evaluation und Anpassung der Pflegemaßnahmen</li>
        </ul>
      </section>

      <section id="assessment">
        <h3>1. Assessment (Pflegeerfassung)</h3>

        <h4>Erstassessment</h4>
        <p>Systematische Erhebung aller pflegerelevanten Informationen beim Eintritt des Klienten.</p>

        <h5>Erhebungsbereiche nach den Lebensaktivitäten (LA)</h5>
        <ol>
          <li><strong>LA 1: Kommunizieren können</strong>
            <ul>
              <li>Sprache, Hör- und Sehfähigkeit</li>
              <li>Kognitive Fähigkeiten</li>
              <li>Orientierung</li>
            </ul>
          </li>
          <li><strong>LA 2: Sich bewegen können</strong>
            <ul>
              <li>Mobilität und Beweglichkeit</li>
              <li>Sturzrisiko</li>
              <li>Hilfsmittel</li>
            </ul>
          </li>
          <li><strong>LA 3: Vitale Funktionen aufrecht erhalten können</strong>
            <ul>
              <li>Atmung, Kreislauf</li>
              <li>Bewusstsein</li>
              <li>Schmerzen</li>
            </ul>
          </li>
          <li><strong>LA 4: Sich pflegen können</strong>
            <ul>
              <li>Körperpflege</li>
              <li>Hautintegrität</li>
              <li>Dekubitusrisiko</li>
            </ul>
          </li>
          <li><strong>LA 5: Essen und trinken können</strong>
            <ul>
              <li>Ernährungszustand</li>
              <li>Schluckfähigkeit</li>
              <li>Flüssigkeitshaushalt</li>
            </ul>
          </li>
          <li><strong>LA 6: Ausscheiden können</strong>
            <ul>
              <li>Blasen- und Darmfunktion</li>
              <li>Kontinenz</li>
              <li>Hilfsmittel</li>
            </ul>
          </li>
          <li><strong>LA 7: Sich kleiden können</strong>
            <ul>
              <li>Selbstständigkeit beim An- und Ausziehen</li>
              <li>Hilfsbedarf</li>
            </ul>
          </li>
          <li><strong>LA 8: Ruhen und schlafen können</strong>
            <ul>
              <li>Schlafgewohnheiten</li>
              <li>Schlafstörungen</li>
              <li>Ruhebedürfnis</li>
            </ul>
          </li>
          <li><strong>LA 9: Sich beschäftigen können</strong>
            <ul>
              <li>Hobbies und Interessen</li>
              <li>Tagesstruktur</li>
              <li>Aktivitäten</li>
            </ul>
          </li>
          <li><strong>LA 10: Sich als Mann oder Frau fühlen können</strong>
            <ul>
              <li>Geschlechtsidentität</li>
              <li>Sexualität</li>
              <li>Intimsphäre</li>
            </ul>
          </li>
          <li><strong>LA 11: Für eine sichere Umgebung sorgen können</strong>
            <ul>
              <li>Wohnsituation</li>
              <li>Sicherheitsrisiken</li>
              <li>Unterstützung durch Angehörige</li>
            </ul>
          </li>
          <li><strong>LA 12: Soziale Bereiche des Lebens sichern können</strong>
            <ul>
              <li>Soziale Kontakte</li>
              <li>Familie und Freunde</li>
              <li>Isolation</li>
            </ul>
          </li>
        </ol>

        <h4>Assessmentinstrumente</h4>
        <ul>
          <li><strong>Braden-Skala:</strong> Dekubitusrisikoeinschätzung</li>
          <li><strong>Morse-Fall-Skala:</strong> Sturzrisikoeinschätzung</li>
          <li><strong>Mini-Mental-Status:</strong> Kognitive Beeinträchtigung</li>
          <li><strong>Schmerzskala:</strong> Schmerzeinschätzung</li>
          <li><strong>RAI-HC:</strong> Comprehensive Geriatric Assessment</li>
        </ul>
      </section>

      <section id="diagnosis">
        <h3>2. Pflegediagnose</h3>

        <p>Identifikation und Formulierung von Pflegeproblemen basierend auf dem Assessment.</p>

        <h4>Struktur einer Pflegediagnose (PES-Format)</h4>
        <ul>
          <li><strong>P (Problem):</strong> Das identifizierte Pflegeproblem</li>
          <li><strong>E (Etiology):</strong> Die Ursache des Problems</li>
          <li><strong>S (Symptoms):</strong> Die Zeichen und Symptome</li>
        </ul>

        <h4>Beispiele für Pflegediagnosen</h4>
        <ul>
          <li>Sturzrisiko bedingt durch Gangunsicherheit, äußert sich in unsicherem Gang</li>
          <li>Dekubitusrisiko bedingt durch Immobilität, äußert sich in Rötung über Steißbein</li>
          <li>Flüssigkeitsmangel bedingt durch reduzierte Trinkmenge, äußert sich in trockenen Schleimhäuten</li>
        </ul>
      </section>

      <section id="planning">
        <h3>3. Pflegeplanung</h3>

        <h4>Pflegeziele definieren</h4>
        <p>Ziele müssen SMART formuliert werden:</p>
        <ul>
          <li><strong>S</strong>pezifisch</li>
          <li><strong>M</strong>essbar</li>
          <li><strong>A</strong>ttraktiv/Akzeptiert</li>
          <li><strong>R</strong>ealistisch</li>
          <li><strong>T</strong>erminiert</li>
        </ul>

        <h4>Pflegemaßnahmen festlegen</h4>
        <p>Konkrete Maßnahmen zur Erreichung der Pflegeziele:</p>
        <ul>
          <li>Direkte Pflegemaßnahmen</li>
          <li>Indirekte Pflegemaßnahmen</li>
          <li>Überwachungsmaßnahmen</li>
          <li>Präventivmaßnahmen</li>
          <li>Edukative Maßnahmen</li>
        </ul>

        <h4>Ressourcen und Prioritäten</h4>
        <ul>
          <li>Vorhandene Ressourcen des Klienten nutzen</li>
          <li>Prioritäten nach Dringlichkeit setzen</li>
          <li>Realistische Zeitplanung</li>
          <li>Einbezug von Angehörigen</li>
        </ul>
      </section>

      <section id="implementation">
        <h3>4. Pflegedurchführung</h3>

        <h4>Grundsätze</h4>
        <ul>
          <li>Pflegeplanung konsequent umsetzen</li>
          <li>Individuelle Anpassungen bei Bedarf</li>
          <li>Kontinuierliche Beobachtung</li>
          <li>Sorgfältige Dokumentation</li>
        </ul>

        <h4>Koordination</h4>
        <ul>
          <li>Abstimmung im Pflegeteam</li>
          <li>Kommunikation mit anderen Berufsgruppen</li>
          <li>Information der Angehörigen</li>
          <li>Koordination mit externen Diensten</li>
        </ul>
      </section>

      <section id="evaluation">
        <h3>5. Pflegeevaluation</h3>

        <h4>Regelmäßige Überprüfung</h4>
        <ul>
          <li><strong>Täglich:</strong> Kurze Situationseinschätzung</li>
          <li><strong>Wöchentlich:</strong> Überprüfung der Pflegeziele</li>
          <li><strong>Monatlich:</strong> Umfassende Evaluation</li>
          <li><strong>Bei Veränderungen:</strong> Sofortige Anpassung</li>
        </ul>

        <h4>Evaluation der Pflegeziele</h4>
        <ul>
          <li>Wurden die Ziele erreicht?</li>
          <li>Welche Maßnahmen waren erfolgreich?</li>
          <li>Was muss angepasst werden?</li>
          <li>Sind neue Probleme aufgetreten?</li>
        </ul>

        <h4>Anpassung der Pflegeplanung</h4>
        <ul>
          <li>Neue Pflegediagnosen formulieren</li>
          <li>Pflegeziele anpassen</li>
          <li>Maßnahmen modifizieren</li>
          <li>Zeitplan überarbeiten</li>
        </ul>
      </section>

      <section id="documentation">
        <h3>6. Dokumentation</h3>

        <h4>Anforderungen an die Dokumentation</h4>
        <ul>
          <li>Vollständig und nachvollziehbar</li>
          <li>Zeitnah und aktuell</li>
          <li>Objektiv und wertfrei</li>
          <li>Strukturiert und übersichtlich</li>
        </ul>

        <h4>Dokumentationselemente</h4>
        <ul>
          <li>Pflegeanamnese</li>
          <li>Pflegediagnosen</li>
          <li>Pflegeziele und -maßnahmen</li>
          <li>Pflegeberichte</li>
          <li>Evaluationen</li>
        </ul>
      </section>

      <section id="quality-assurance">
        <h3>Qualitätssicherung</h3>

        <h4>Interne Qualitätskontrolle</h4>
        <ul>
          <li>Regelmäßige Pflegevisiten</li>
          <li>Supervision und Beratung</li>
          <li>Pflegequalitätszirkel</li>
          <li>Fortbildungen</li>
        </ul>

        <h4>Externe Qualitätskontrolle</h4>
        <ul>
          <li>Pflegequalitätsmessungen</li>
          <li>Audits und Zertifizierungen</li>
          <li>Kundenzufriedenheitserhebungen</li>
          <li>Beschwerdemanagement</li>
        </ul>
      </section>
    </div>
    """,
    description: "Systematischer Prozess zur individuellen Pflegeplanung",
    page_type: "process",
    status: "published",
    order: 3
  },
  %{
    title: "Neue Klienten",
    slug: "neue-klienten",
    content: """
    <div class="process-content">
      <section id="process-header">
        <div class="process-header-info">
          <div class="process-title-section">
            <span class="process-number">P-004</span>
            <h2>Prozess: Aufnahme neuer Klienten</h2>
            <span class="approval-status approved">✓ Genehmigt</span>
          </div>
        </div>
      </section>

      <section id="overview">
        <h3>Übersicht</h3>
        <p>Dieser Prozess regelt die systematische Aufnahme und Integration neuer Klienten in die Spitex Bemeda Betreuung.</p>

        <div class="info-box info">
          <h4>🎯 Ziel</h4>
          <p>Einen reibungslosen Übergang für neue Klienten zu gewährleisten und von Anfang an eine qualitativ hochwertige Betreuung sicherzustellen.</p>
        </div>
      </section>

      <section id="initial-contact">
        <h3>1. Erstkontakt und Anfrage</h3>

        <h4>Eingang der Anfrage</h4>
        <ul>
          <li><strong>Telefonisch:</strong> Direkte Kontaktaufnahme durch Klient/Angehörige</li>
          <li><strong>Schriftlich:</strong> Verordnung vom Arzt oder Spital</li>
          <li><strong>Digital:</strong> Online-Anfrage über Website</li>
          <li><strong>Überweisung:</strong> Von anderen Institutionen</li>
        </ul>

        <h4>Erstberatung</h4>
        <ul>
          <li>Bedarfsabklärung durchführen</li>
          <li>Verfügbarkeit prüfen</li>
          <li>Kostenvoranschlag erstellen</li>
          <li>Informationen über Leistungen bereitstellen</li>
          <li>Termin für Erstbesuch vereinbaren</li>
        </ul>

        <h4>Erforderliche Unterlagen</h4>
        <ul>
          <li>Ärztliche Verordnung</li>
          <li>Versicherungsnachweis</li>
          <li>Medikamentenliste</li>
          <li>Relevante medizinische Berichte</li>
          <li>Kontaktdaten Angehörige/Bezugspersonen</li>
        </ul>
      </section>

      <section id="assessment-visit">
        <h3>2. Erstbesuch und Assessment</h3>

        <h4>Vorbereitung des Erstbesuchs</h4>
        <ul>
          <li>Terminbestätigung mit Klient</li>
          <li>Mitarbeiterzuteilung (qualifizierte Pflegefachperson)</li>
          <li>Unterlagen zusammenstellen</li>
          <li>Assessment-Bögen vorbereiten</li>
        </ul>

        <h4>Durchführung des Erstbesuchs</h4>

        <h5>Begrüßung und Vorstellung</h5>
        <ul>
          <li>Professionelle Begrüßung</li>
          <li>Vorstellung der Spitex Bemeda</li>
          <li>Erklärung des Ablaufs</li>
          <li>Vertrauensaufbau</li>
        </ul>

        <h5>Umfassendes Assessment</h5>
        <ul>
          <li><strong>Gesundheitszustand:</strong> Aktuelle Diagnosen, Symptome, Medikation</li>
          <li><strong>Funktionale Fähigkeiten:</strong> ADL-Assessment (Activities of Daily Living)</li>
          <li><strong>Wohnsituation:</strong> Sicherheit, Zugänglichkeit, Hilfsmittel</li>
          <li><strong>Soziales Umfeld:</strong> Familie, Freunde, Nachbarschaft</li>
          <li><strong>Ressourcen:</strong> Vorhandene Fähigkeiten und Unterstützung</li>
          <li><strong>Wünsche und Ziele:</strong> Erwartungen des Klienten</li>
        </ul>

        <h5>Risikobeurteilung</h5>
        <ul>
          <li>Sturzrisiko (Morse-Fall-Skala)</li>
          <li>Dekubitusrisiko (Braden-Skala)</li>
          <li>Ernährungsrisiko (MNA)</li>
          <li>Kognitive Beeinträchtigung (MMSE)</li>
          <li>Depressions-Screening</li>
        </ul>
      </section>

      <section id="care-planning">
        <h3>3. Pflegeplanung und Zielsetzung</h3>

        <h4>Pflegediagnosen formulieren</h4>
        <ul>
          <li>Identifikation der Pflegeprobleme</li>
          <li>Priorisierung nach Dringlichkeit</li>
          <li>Ursachenanalyse</li>
          <li>Ressourcenorientierte Betrachtung</li>
        </ul>

        <h4>Pflegeziele definieren</h4>
        <ul>
          <li><strong>Kurzziele:</strong> Innerhalb von 1-2 Wochen erreichbar</li>
          <li><strong>Langziele:</strong> Innerhalb von 3-6 Monaten erreichbar</li>
          <li><strong>SMART-Kriterien:</strong> Spezifisch, messbar, akzeptiert, realistisch, terminiert</li>
          <li><strong>Klientenbeteiligung:</strong> Gemeinsame Zielsetzung</li>
        </ul>

        <h4>Pflegeplanung erstellen</h4>
        <ul>
          <li>Konkrete Pflegemaßnahmen festlegen</li>
          <li>Zeitplan und Frequenz bestimmen</li>
          <li>Verantwortlichkeiten definieren</li>
          <li>Hilfsmittel und Ressourcen planen</li>
        </ul>
      </section>

      <section id="contract-insurance">
        <h3>4. Vertragsabschluss und Versicherungsklärung</h3>

        <h4>Betreuungsvertrag</h4>
        <ul>
          <li>Leistungsvereinbarung erstellen</li>
          <li>Kosten und Finanzierung klären</li>
          <li>Rechte und Pflichten erläutern</li>
          <li>Datenschutz und Schweigepflicht</li>
          <li>Kündigungsmodalitäten</li>
        </ul>

        <h4>Versicherungsabklärung</h4>
        <ul>
          <li><strong>Grundversicherung:</strong> KVG-pflichtige Leistungen</li>
          <li><strong>Zusatzversicherung:</strong> Komplementäre Leistungen</li>
          <li><strong>Kostengutsprache:</strong> Bei notwendigen Leistungen</li>
          <li><strong>Eigenanteil:</strong> Franchise und Selbstbehalt klären</li>
        </ul>

        <h4>Kostenvoranschlag</h4>
        <ul>
          <li>Detaillierte Kostenaufstellung</li>
          <li>Leistungskatalog mit Tarifen</li>
          <li>Häufigkeit und Dauer der Einsätze</li>
          <li>Zusatzleistungen und Material</li>
        </ul>
      </section>

      <section id="care-implementation">
        <h3>5. Betreuungsstart</h3>

        <h4>Teamzuteilung</h4>
        <ul>
          <li><strong>Bezugspflegeperson:</strong> Hauptverantwortliche Fachperson</li>
          <li><strong>Pflegeteam:</strong> Weitere beteiligte Mitarbeitende</li>
          <li><strong>Vertretungsregelung:</strong> Bei Abwesenheiten</li>
          <li><strong>Fachliche Qualifikation:</strong> Entsprechend Pflegebedarf</li>
        </ul>

        <h4>Einführungsphase</h4>
        <ul>
          <li><strong>Erste Woche:</strong> Tägliche Kontakte zur Gewöhnung</li>
          <li><strong>Beziehungsaufbau:</strong> Vertrauen schaffen</li>
          <li><strong>Anpassungen:</strong> Pflegeplan bei Bedarf modifizieren</li>
          <li><strong>Feedback:</strong> Zufriedenheit des Klienten erfragen</li>
        </ul>

        <h4>Übergabe und Kommunikation</h4>
        <ul>
          <li>Strukturierte Übergabe zwischen Schichten</li>
          <li>Kontinuierliche Dokumentation</li>
          <li>Regelmäßige Teamsitzungen</li>
          <li>Austausch mit Angehörigen</li>
        </ul>
      </section>

      <section id="follow-up">
        <h3>6. Nachbetreuung und Evaluation</h3>

        <h4>Erste Evaluation (nach 2 Wochen)</h4>
        <ul>
          <li>Zufriedenheit des Klienten erheben</li>
          <li>Pflegeziele überprüfen</li>
          <li>Anpassungsbedarf identifizieren</li>
          <li>Teamfeedback einholen</li>
        </ul>

        <h4>Regelmäßige Evaluationen</h4>
        <ul>
          <li><strong>Monatlich:</strong> Pflegeplanung überprüfen</li>
          <li><strong>Quartalsweise:</strong> Umfassende Neubewertung</li>
          <li><strong>Bei Veränderungen:</strong> Sofortige Anpassung</li>
          <li><strong>Jährlich:</strong> Gesamtevaluation</li>
        </ul>

        <h4>Qualitätssicherung</h4>
        <ul>
          <li>Kundenzufriedenheitserhebung</li>
          <li>Interne Qualitätskontrolle</li>
          <li>Beschwerdemanagement</li>
          <li>Kontinuierliche Verbesserung</li>
        </ul>
      </section>

      <section id="special-situations">
        <h3>7. Besondere Situationen</h3>

        <h4>Notfallaufnahme</h4>
        <ul>
          <li>Verkürzte Assessment-Phase</li>
          <li>Sofortiger Betreuungsstart</li>
          <li>Nachträgliche Vollständige Abklärung</li>
          <li>Enge Zusammenarbeit mit Spital/Arzt</li>
        </ul>

        <h4>Komplexe Pflegesituationen</h4>
        <ul>
          <li>Interdisziplinäre Zusammenarbeit</li>
          <li>Spezialisierte Fachkräfte einbeziehen</li>
          <li>Erweiterte Schulung des Teams</li>
          <li>Zusätzliche Qualitätskontrollen</li>
        </ul>

        <h4>Palliative Situationen</h4>
        <ul>
          <li>Spezielles Palliative-Care-Assessment</li>
          <li>Symptomkontrolle und Schmerzmanagement</li>
          <li>Psychosoziale Unterstützung</li>
          <li>Angehörigenbegleitung</li>
        </ul>
      </section>

      <section id="checklist">
        <h3>Checkliste Neue Klienten</h3>

        <div class="checklist">
          <h4>□ Vor dem Erstbesuch</h4>
          <ul>
            <li>□ Unterlagen vollständig erhalten</li>
            <li>□ Versicherung geklärt</li>
            <li>□ Termin vereinbart</li>
            <li>□ Mitarbeiterin zugeteilt</li>
            <li>□ Assessment-Bögen vorbereitet</li>
          </ul>

          <h4>□ Beim Erstbesuch</h4>
          <ul>
            <li>□ Umfassendes Assessment durchgeführt</li>
            <li>□ Risikobeurteilung erstellt</li>
            <li>□ Pflegeplanung besprochen</li>
            <li>□ Vertrag erklärt</li>
            <li>□ Nächste Schritte vereinbart</li>
          </ul>

          <h4>□ Nach dem Erstbesuch</h4>
          <ul>
            <li>□ Pflegeplanung dokumentiert</li>
            <li>□ Team informiert</li>
            <li>□ Einsatzplan erstellt</li>
            <li>□ Kostenvoranschlag versandt</li>
            <li>□ Betreuungsstart geplant</li>
          </ul>

          <h4>□ Betreuungsstart</h4>
          <ul>
            <li>□ Bezugspflegeperson vorgestellt</li>
            <li>□ Erste Pflegemaßnahmen umgesetzt</li>
            <li>□ Dokumentation begonnen</li>
            <li>□ Angehörige informiert</li>
            <li>□ Evaluation geplant</li>
          </ul>
        </div>
      </section>
    </div>
    """,
    description: "Systematische Aufnahme und Integration neuer Klienten",
    page_type: "process",
    status: "published",
    order: 4
  },
  %{
    title: "Eintritt neuer Mitarbeiter",
    slug: "eintritt",
    content: """
    <div class="process-content">
      <section id="process-header">
        <div class="process-header-info">
          <div class="process-title-section">
            <span class="process-number">P-005</span>
            <h2>Prozess: Eintritt neuer Mitarbeiter</h2>
            <span class="approval-status approved">✓ Genehmigt</span>
          </div>
        </div>
      </section>

      <section id="overview">
        <h3>Übersicht</h3>
        <p>Dieser Prozess regelt die systematische Einarbeitung neuer Mitarbeitender und gewährleistet eine erfolgreiche Integration ins Team.</p>
      </section>

      <section id="preparation">
        <h3>1. Vorbereitung vor Stellenantritt</h3>
        <ul>
          <li>Arbeitsplatz einrichten</li>
          <li>IT-Zugänge beantragen</li>
          <li>Einarbeitungsplan erstellen</li>
          <li>Mentor/Mentorin bestimmen</li>
          <li>Willkommenspaket vorbereiten</li>
        </ul>
      </section>

      <section id="first-day">
        <h3>2. Erster Arbeitstag</h3>
        <ul>
          <li>Begrüßung durch Vorgesetzte</li>
          <li>Betriebsrundgang</li>
          <li>Vorstellung im Team</li>
          <li>Aushändigung Arbeitsunterlagen</li>
          <li>IT-Einrichtung</li>
          <li>Erste Schulungen</li>
        </ul>
      </section>

      <section id="integration">
        <h3>3. Einarbeitungsphase</h3>
        <ul>
          <li>Strukturierte Einarbeitung nach Plan</li>
          <li>Regelmäßige Feedbackgespräche</li>
          <li>Fortbildungen und Schulungen</li>
          <li>Evaluation nach Probezeit</li>
        </ul>
      </section>
    </div>
    """,
    description: "Systematische Einarbeitung neuer Mitarbeitender",
    page_type: "process",
    status: "published",
    order: 5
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
