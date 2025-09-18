// Global Search Functionality for Spitex Bemeda Handbuch
// This script enables searching across all pages and sections

class HandbookSearch {
    constructor() {
        this.searchData = this.initializeSearchData();
        this.initializeSearchListeners();
    }

    initializeSearchData() {
        return [
            // Main Departments
            {
                title: "Verwaltungsrat",
                type: "abteilung",
                url: "index.html#verwaltungsrat",
                description: "Strategische Entscheidungen und langfristige Planung für alle Standorte",
                keywords: ["verwaltungsrat", "vr", "strategie", "präsident", "führung", "entscheidung"]
            },
            {
                title: "Administration",
                type: "abteilung", 
                url: "index.html#administration",
                description: "Verwaltung, Koordination und operative Abläufe",
                keywords: ["administration", "admin", "verwaltung", "koordination", "lernende"]
            },
            {
                title: "HR (Personal)",
                type: "abteilung",
                url: "index.html#hr", 
                description: "Personalwesen, Mitarbeiterbetreuung und Entwicklung",
                keywords: ["hr", "personal", "mitarbeiter", "berufsbildung", "schulung"]
            },
            {
                title: "Pflege",
                type: "abteilung",
                url: "index.html#pflege",
                description: "Direkte Patientenbetreuung und medizinische Versorgung",
                keywords: ["pflege", "patient", "pdl", "medizin", "betreuung", "kantone"]
            },
            {
                title: "Finanzen", 
                type: "abteilung",
                url: "index.html#finanzen",
                description: "Buchhaltung, Finanzmanagement und Controlling",
                keywords: ["finanzen", "buchhaltung", "controlling", "budget", "kosten"]
            },
            {
                title: "Marketing & Akquisition",
                type: "abteilung",
                url: "index.html#marketing",
                description: "Kundengewinnung und -bindung",
                keywords: ["marketing", "akquisition", "kunden", "werbung", "kommunikation"]
            },

            // Process Pages
            {
                title: "Hygiene und Infektionsprävention",
                type: "prozess",
                url: "hygiene.html",
                description: "P-001: Hygienische Standards zur Infektionsprävention in der Patientenbetreuung",
                keywords: ["hygiene", "infektion", "prävention", "handhygiene", "desinfektion", "p-001"]
            },
            {
                title: "Mitarbeitereintritt",
                type: "prozess", 
                url: "eintritt.html",
                description: "P-002: Einstellung neuer Mitarbeiter mit rechtlicher Compliance",
                keywords: ["eintritt", "mitarbeiter", "einstellung", "onboarding", "personal", "p-002"]
            },
            {
                title: "Stundenkürzung durch KK",
                type: "prozess",
                url: "stunden-kuerzung.html", 
                description: "Prozess zur Behandlung von Stundenkürzungen durch Krankenkassen",
                keywords: ["stundenkürzung", "krankenkasse", "kk", "stunden", "kürzung"]
            },
            {
                title: "Pflegeplanung",
                type: "prozess",
                url: "pflegeplanung.html",
                description: "Systematische Planung der Patientenpflege und Behandlung",
                keywords: ["pflegeplanung", "planung", "patient", "behandlung", "pflege"]
            },
            {
                title: "Kontrollbesuch vor Ort", 
                type: "prozess",
                url: "kontrollbesuch.html",
                description: "Qualitätskontrolle durch Vor-Ort-Besuche",
                keywords: ["kontrollbesuch", "kontrolle", "qualität", "besuch", "vor ort"]
            },
            {
                title: "Neue Klienten Erfassung",
                type: "prozess",
                url: "neue-klienten.html", 
                description: "Aufnahme und Erfassung neuer Klienten im System",
                keywords: ["neue klienten", "klienten", "erfassung", "aufnahme", "registrierung"]
            },
            {
                title: "Ablauf Verordnung",
                type: "prozess",
                url: "ablauf-verordnung.html",
                description: "Verordnungsablauf und medizinische Anweisungen",
                keywords: ["verordnung", "ablauf", "medizin", "anweisung", "arzt"]
            },
            {
                title: "Klienten im Verua erfassen", 
                type: "prozess",
                url: "klienten-verua.html",
                description: "Erfassung von Klienten im Verua-System",
                keywords: ["verua", "klienten", "erfassung", "system", "dokumentation"]
            },
            {
                title: "Inter RaiHC Schweiz",
                type: "prozess", 
                url: "inter-raihc.html",
                description: "Anwendung des Inter RaiHC Systems in der Schweiz",
                keywords: ["inter raihc", "raihc", "schweiz", "assessment", "bewertung"]
            },
            {
                title: "Unterlagen nach Eintritt an HR",
                type: "prozess",
                url: "unterlagen-eintritt.html", 
                description: "Übermittlung der Eintrittsunterlagen an die HR-Abteilung",
                keywords: ["unterlagen", "eintritt", "hr", "dokumente", "übermittlung"]
            },

            // Locations
            {
                title: "Standort Luzern",
                type: "standort",
                url: "index.html",
                description: "Spitex Bemeda Standort Luzern mit VR Präsident und HR-Abteilung",
                keywords: ["luzern", "standort", "präsident", "hr", "zentrale"]
            },
            {
                title: "Standort Zürich", 
                type: "standort",
                url: "index.html",
                description: "Spitex Bemeda Standort Zürich mit Administration",
                keywords: ["zürich", "standort", "administration", "verwaltung"]
            },
            {
                title: "Standort Aadorf",
                type: "standort", 
                url: "index.html",
                description: "Spitex Bemeda Standort Aadorf mit Finanzen",
                keywords: ["aadorf", "standort", "finanzen", "buchhaltung"]
            }
        ];
    }

    initializeSearchListeners() {
        // Initialize search on all pages
        document.addEventListener('DOMContentLoaded', () => {
            const searchInput = document.getElementById('searchInput');
            if (searchInput) {
                this.setupSearchInput(searchInput);
            }
        });
    }

    setupSearchInput(searchInput) {
        const container = searchInput.parentElement;
        container.classList.add('search-container');
        
        // Create results container
        const resultsDiv = document.createElement('div');
        resultsDiv.className = 'search-results';
        resultsDiv.id = 'searchResults';
        container.appendChild(resultsDiv);

        // Add input event listener
        searchInput.addEventListener('input', (e) => {
            this.performSearch(e.target.value, resultsDiv);
        });

        // Hide results when clicking outside
        document.addEventListener('click', (e) => {
            if (!container.contains(e.target)) {
                resultsDiv.style.display = 'none';
            }
        });

        // Handle keyboard navigation
        searchInput.addEventListener('keydown', (e) => {
            this.handleKeyboardNavigation(e, resultsDiv);
        });
    }

    performSearch(query, resultsDiv) {
        if (query.length < 2) {
            resultsDiv.style.display = 'none';
            return;
        }

        const results = this.searchData.filter(item => {
            const searchTerms = query.toLowerCase().split(' ');
            return searchTerms.some(term => 
                item.title.toLowerCase().includes(term) ||
                item.description.toLowerCase().includes(term) ||
                item.keywords.some(keyword => keyword.toLowerCase().includes(term))
            );
        });

        this.displayResults(results, query, resultsDiv);
    }

    displayResults(results, query, resultsDiv) {
        resultsDiv.innerHTML = '';

        if (results.length === 0) {
            resultsDiv.innerHTML = `
                <div class="search-result-item">
                    <div class="search-result-title">Keine Ergebnisse gefunden</div>
                    <div class="search-result-description">Versuchen Sie andere Suchbegriffe</div>
                </div>
            `;
            resultsDiv.style.display = 'block';
            return;
        }

        results.slice(0, 8).forEach((result, index) => {
            const resultDiv = document.createElement('div');
            resultDiv.className = 'search-result-item';
            resultDiv.tabIndex = 0;
            
            resultDiv.innerHTML = `
                <div class="search-result-title">${this.highlightText(result.title, query)}</div>
                <div class="search-result-type">${result.type}</div>
                <div class="search-result-description">${this.highlightText(result.description, query)}</div>
            `;

            resultDiv.addEventListener('click', () => {
                this.navigateToResult(result);
            });

            resultDiv.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    this.navigateToResult(result);
                }
            });

            resultsDiv.appendChild(resultDiv);
        });

        resultsDiv.style.display = 'block';
    }

    highlightText(text, query) {
        const terms = query.toLowerCase().split(' ');
        let highlightedText = text;
        
        terms.forEach(term => {
            if (term.length > 1) {
                const regex = new RegExp(`(${term})`, 'gi');
                highlightedText = highlightedText.replace(regex, '<span class="highlight">$1</span>');
            }
        });
        
        return highlightedText;
    }

    navigateToResult(result) {
        if (result.url.includes('#')) {
            // Same page anchor
            if (result.url.startsWith('index.html#')) {
                if (window.location.pathname.endsWith('index.html') || window.location.pathname.endsWith('/')) {
                    // Already on index page, just scroll to section
                    const anchor = result.url.split('#')[1];
                    const element = document.querySelector(`[data-dept="${anchor}"]`) || document.getElementById(anchor);
                    if (element) {
                        element.scrollIntoView({ behavior: 'smooth' });
                        // If it's a department card, expand it
                        if (element.classList.contains('dept-card')) {
                            const header = element.querySelector('.dept-header');
                            const content = element.querySelector('.dept-content');
                            if (header && content && !content.classList.contains('active')) {
                                header.click();
                            }
                        }
                    }
                } else {
                    // Navigate to index page with anchor
                    window.location.href = result.url;
                }
            }
        } else {
            // Navigate to different page
            window.location.href = result.url;
        }
        
        // Hide search results
        document.getElementById('searchResults').style.display = 'none';
    }

    handleKeyboardNavigation(e, resultsDiv) {
        const items = resultsDiv.querySelectorAll('.search-result-item');
        if (items.length === 0) return;

        let currentIndex = Array.from(items).findIndex(item => item === document.activeElement);

        switch (e.key) {
            case 'ArrowDown':
                e.preventDefault();
                currentIndex = currentIndex < items.length - 1 ? currentIndex + 1 : 0;
                items[currentIndex].focus();
                break;
                
            case 'ArrowUp':
                e.preventDefault();
                currentIndex = currentIndex > 0 ? currentIndex - 1 : items.length - 1;
                items[currentIndex].focus();
                break;
                
            case 'Escape':
                resultsDiv.style.display = 'none';
                e.target.blur();
                break;
        }
    }
}

// Initialize search functionality
const handbookSearch = new HandbookSearch();