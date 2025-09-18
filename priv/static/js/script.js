// js/script.js

// Dashboard View Management and Search functionality
document.addEventListener('DOMContentLoaded', function() {
    // View toggle functionality
    document.querySelectorAll('.view-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const view = this.dataset.view;
            
            // Update active button
            document.querySelectorAll('.view-btn').forEach(b => b.classList.remove('active'));
            this.classList.add('active');
            
            // Update active view
            document.querySelectorAll('.view').forEach(v => v.classList.remove('active'));
            const targetView = document.querySelector(`.${view}-view`);
            if (targetView) {
                targetView.classList.add('active');
            }
        });
    });

    // Search functionality
    const searchInput = document.getElementById('search');
    const viewSelect = document.getElementById('viewSelect');
    
    if (searchInput) {
        searchInput.addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase();
            searchContent(searchTerm);
        });
    }
    
    // View selection functionality for ablauf-verordnung page
    if (viewSelect) {
        viewSelect.addEventListener('change', function(e) {
            changeView(e.target.value);
        });
    }
    
    // Initialize any additional functionality
    initializePage();
});

// View change functionality specific to ablauf-verordnung page
function changeView(viewType) {
    const sections = document.querySelectorAll('.content-section');
    const checklists = document.querySelectorAll('.checklist-container');
    const departments = document.querySelectorAll('.department');
    
    // Hide all content initially
    sections.forEach(section => section.classList.add('hidden'));
    checklists.forEach(checklist => checklist.style.display = 'none');
    departments.forEach(dept => dept.style.display = 'none');
    
    switch(viewType) {
        case 'gesamt':
            // Show overview and all departments
            document.getElementById('overview').classList.remove('hidden');
            document.getElementById('departments').classList.remove('hidden');
            document.getElementById('diagrams').classList.remove('hidden');
            departments.forEach(dept => dept.style.display = 'block');
            break;
        case 'strategisch':
            showDepartmentView('strategisch', 'Strategisch');
            break;
        case 'administration':
            showDepartmentView('administration', 'Administration');
            break;
        case 'hr':
            showDepartmentView('hr', 'HR');
            break;
        case 'pflege':
            showDepartmentView('pflege', 'Pflege');
            break;
        case 'finanzen':
            showDepartmentView('finanzen', 'Finanzen');
            break;
        case 'marketing':
            showDepartmentView('marketing', 'Marketing & Akquisition');
            break;
        case 'lernende':
            showDepartmentView('lernende', 'Lernende');
            break;
        default:
            // Default to overview
            document.getElementById('overview').classList.remove('hidden');
            document.getElementById('departments').classList.remove('hidden');
            document.getElementById('diagrams').classList.remove('hidden');
            departments.forEach(dept => dept.style.display = 'block');
    }
}

function showDepartmentView(deptType, deptName) {
    // Show specific department section
    const deptElement = document.querySelector(`[data-dept="${deptType}"]`);
    if (deptElement && deptElement.classList.contains('department')) {
        document.getElementById('departments').classList.remove('hidden');
        deptElement.style.display = 'block';
        // Open the department details
        deptElement.open = true;
    }
    
    // Show corresponding checklist
    const checklistElement = document.querySelector(`.checklist-container[data-dept="${deptType}"]`);
    if (checklistElement) {
        document.getElementById('checklists').classList.remove('hidden');
        checklistElement.style.display = 'block';
    }
    
    // Show relevant diagrams
    document.getElementById('diagrams').classList.remove('hidden');
    
    // Update page title dynamically
    const pageTitle = document.querySelector('header h2');
    if (pageTitle) {
        pageTitle.textContent = `Prozess: Ablauf Verordnung - ${deptName}`;
    }
}

// Search functionality with department filtering
function search(searchTerm) {
    if (typeof searchContent === 'function') {
        searchContent(searchTerm);
    }
}

// Person profile functionality
function openPersonProfile(personId) {
    // Create person profile URL
    window.open(`person-profile.html?id=${personId}`, '_blank');
}

// Kanton detail functionality
function openKantonDetail(kantonId) {
    // Create kanton detail page URL
    window.open(`kanton-detail.html?id=${kantonId}`, '_blank');
}

function searchContent(searchTerm) {
    const sections = document.querySelectorAll('main section');
    const searchableElements = document.querySelectorAll('h2, h3, p, li');
    
    // Clear previous highlights
    clearHighlights();
    
    if (searchTerm.length < 2) {
        // Show all content if search term is too short
        sections.forEach(section => {
            section.style.display = 'block';
        });
        return;
    }
    
    let hasResults = false;
    
    searchableElements.forEach(element => {
        const text = element.textContent.toLowerCase();
        const parentSection = element.closest('section');
        
        if (text.includes(searchTerm)) {
            // Highlight matching text
            highlightText(element, searchTerm);
            
            // Show parent section
            if (parentSection) {
                parentSection.style.display = 'block';
                hasResults = true;
            }
        }
    });
    
    // Hide sections without matches
    sections.forEach(section => {
        if (!section.querySelector('.highlight')) {
            section.style.display = 'none';
        }
    });
    
    // Show "no results" message if needed
    showNoResultsMessage(!hasResults);
}

function highlightText(element, searchTerm) {
    const text = element.innerHTML;
    const regex = new RegExp(`(${escapeRegex(searchTerm)})`, 'gi');
    const highlightedText = text.replace(regex, '<span class="highlight">$1</span>');
    element.innerHTML = highlightedText;
}

function clearHighlights() {
    const highlights = document.querySelectorAll('.highlight');
    highlights.forEach(highlight => {
        const parent = highlight.parentNode;
        parent.replaceChild(document.createTextNode(highlight.textContent), highlight);
        parent.normalize();
    });
    
    // Remove "no results" message
    const noResultsMsg = document.querySelector('.no-results');
    if (noResultsMsg) {
        noResultsMsg.remove();
    }
}

function escapeRegex(string) {
    return string.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

function showNoResultsMessage(show) {
    const existingMsg = document.querySelector('.no-results');
    
    if (show && !existingMsg) {
        const main = document.querySelector('main');
        const noResultsDiv = document.createElement('div');
        noResultsDiv.className = 'no-results';
        noResultsDiv.innerHTML = '<p style="text-align: center; color: #666; font-style: italic;">Keine Suchergebnisse gefunden.</p>';
        main.appendChild(noResultsDiv);
    } else if (!show && existingMsg) {
        existingMsg.remove();
    }
}

function initializePage() {
    // Initialize department toggles
    initializeDepartmentToggles();
    
    // Initialize matrix view toggles
    initializeMatrixView();
    
    // Add smooth scrolling for anchor links
    const anchorLinks = document.querySelectorAll('a[href^="#"]');
    anchorLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
    
    // Add keyboard shortcuts
    document.addEventListener('keydown', function(e) {
        // Ctrl/Cmd + F to focus search
        if ((e.ctrlKey || e.metaKey) && e.key === 'f') {
            e.preventDefault();
            const searchInput = document.getElementById('search');
            if (searchInput) {
                searchInput.focus();
                searchInput.select();
            }
        }
        
        // Escape to clear search
        if (e.key === 'Escape') {
            const searchInput = document.getElementById('search');
            if (searchInput && document.activeElement === searchInput) {
                searchInput.value = '';
                searchContent('');
            }
        }
    });
    
    // Add print preparation
    window.addEventListener('beforeprint', function() {
        // Clear search highlights before printing
        clearHighlights();
        
        // Show all content for printing
        const sections = document.querySelectorAll('main section');
        sections.forEach(section => {
            section.style.display = 'block';
        });
    });
}

// Department toggle functionality
function initializeDepartmentToggles() {
    const departments = document.querySelectorAll('.department');
    
    departments.forEach(dept => {
        const header = dept.querySelector('h3');
        if (header) {
            header.addEventListener('click', function() {
                dept.classList.toggle('expanded');
                
                // Update toggle icon
                const toggle = header.querySelector('.toggle');
                if (toggle) {
                    toggle.textContent = dept.classList.contains('expanded') ? '▼' : '▶';
                }
            });
        }
    });
}

// Matrix view functionality
function initializeMatrixView() {
    const viewButtons = document.querySelectorAll('.view-btn');
    const processCards = document.querySelectorAll('.process-card');
    
    viewButtons.forEach(btn => {
        btn.addEventListener('click', function() {
            // Update active button
            viewButtons.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            
            const view = btn.dataset.view;
            filterProcessesByView(view);
        });
    });
}

function filterProcessesByView(view) {
    const processGrid = document.getElementById('process-grid');
    const siteView = document.getElementById('site-view');
    const processCards = document.querySelectorAll('.process-card');
    
    // Hide all views first
    processGrid.style.display = 'none';
    siteView.style.display = 'none';
    
    switch (view) {
        case 'all':
            processGrid.style.display = 'grid';
            processCards.forEach(card => {
                card.style.display = 'block';
            });
            break;
        case 'gesamtprozess':
            processGrid.style.display = 'grid';
            processCards.forEach(card => {
                // Show only approved processes for Gesamtprozess view
                if (card.dataset.status === 'approved') {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
            break;
        case 'department':
            processGrid.style.display = 'grid';
            // Group by departments - could be enhanced with actual grouping
            processCards.forEach(card => {
                card.style.display = 'block';
            });
            break;
        case 'function':
            processGrid.style.display = 'grid';
            // Group by functions - could be enhanced with actual grouping
            processCards.forEach(card => {
                card.style.display = 'block';
            });
            break;
        case 'site':
            siteView.style.display = 'block';
            break;
        default:
            processGrid.style.display = 'grid';
            processCards.forEach(card => {
                card.style.display = 'block';
            });
    }
}

// Add CSS for search highlights dynamically
const style = document.createElement('style');
style.textContent = `
    .highlight {
        background-color: #ffeb3b;
        padding: 2px 4px;
        border-radius: 2px;
        font-weight: bold;
    }
    
    .no-results {
        text-align: center;
        padding: 40px 20px;
        color: #666;
    }
`;
document.head.appendChild(style);

// Handle "to be generated" links
document.addEventListener('DOMContentLoaded', function() {
    // List of pages that should redirect to to-be-generated.html
    const toBeGeneratedPages = [
        'benutzer-profil.html',
        'patientenaufnahme-prozess.html',
        'kontaktaufnahme-verfahren.html',
        'pflegeplanung-system.html',
        'medikamenten-handhabung.html',
        'medikamenten-lagerung.html',
        'medikamenten-verabreichung.html',
        'medikamenten-katalog.html',
        'qualitaets-ueberwachung.html',
        'qualitaets-verbesserung.html',
        'pflegequalitaet-standards.html',
        'hygienerichtlinien-system.html',
        'externe-regulierung.html',
        'personalbestand-verwaltung.html',
        'hr-system.html',
        'audit-anforderungen.html',
        'qualitaetsmanagement-system.html',
        'schulungsmanagement-system.html',
        'hygiene-umsetzung-system.html',
        'compliance-ueberwachung.html',
        'qualifizierte-mitarbeiter-pool.html',
        'einsatzplanung-system.html',
        'sichere-pflegeleistungen.html',
        'patientenversorgung-system.html',
        'compliance-berichte.html',
        'strategische-fuehrung.html',
        'hr-system-schnittstelle.html',
        'dokumentenmanagement-schnittstelle.html',
        'externe-richtlinien-feed.html',
        'audit-ergebnisse-feed.html',
        'checkliste_persoenliche_hygiene.pdf',
        'checkliste_handhygiene.pdf',
        'checkliste_schutzmassnahmen.pdf',
        'checkliste_mitarbeiter_unterlagen.pdf',
        'checkliste_klient_unterlagen.pdf',
        'patientenaufnahme.html',
        'medikamentenmanagement.html',
        'qualitaetssicherung.html',
        'hygiene-edit.html',
        'eintritt-edit.html',
        'patientenaufnahme-edit.html',
        'medikamentenmanagement-edit.html',
        'qualitaetssicherung-edit.html'
    ];

    // Find all links that should redirect
    const links = document.querySelectorAll('a');
    links.forEach(link => {
        const href = link.getAttribute('href');
        if (href && toBeGeneratedPages.some(page => href.includes(page))) {
            // Extract page name for display
            let pageName = href.split('/').pop().split('?')[0];
            pageName = pageName.replace('.html', '').replace('.pdf', '');
            pageName = pageName.replace(/-/g, ' ').replace(/_/g, ' ');
            
            // Update link to redirect to to-be-generated.html with page parameter
            link.href = `to-be-generated.html?page=${encodeURIComponent(pageName)}`;
            
            // Add visual indicator for to-be-generated links
            link.classList.add('to-be-generated-link');
            if (!link.querySelector('.generation-indicator')) {
                const indicator = document.createElement('span');
                indicator.className = 'generation-indicator';
                indicator.textContent = ' 🚧';
                indicator.title = 'Diese Seite wird noch erstellt';
                link.appendChild(indicator);
            }
        }
    });
});

// Add CSS for to-be-generated links
const toBeGeneratedStyle = document.createElement('style');
toBeGeneratedStyle.textContent = `
    .to-be-generated-link {
        color: #856404 !important;
        font-style: italic;
    }
    
    .generation-indicator {
        font-size: 0.8em;
        opacity: 0.7;
    }
    
    .to-be-generated-link:hover {
        color: #533f02 !important;
    }
`;
document.head.appendChild(toBeGeneratedStyle);