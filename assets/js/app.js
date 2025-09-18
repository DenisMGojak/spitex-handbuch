// If you want to use Phoenix channels, run `mix help phx.gen.channel`
// to get started and then uncomment the line below.
// import "./user_socket.js"

// You can include dependencies in two ways.
//
// The simplest option is to put them in assets/vendor and
// import them using relative paths:
//
//     import "../vendor/some-package.js"
//
// Alternatively, you can `npm install some-package --prefix assets` and import
// them using a path starting with the package name:
//
//     import "some-package"
//

// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html"
// Establish Phoenix Socket and LiveView configuration.
import {Socket} from "phoenix"
import {LiveSocket} from "phoenix_live_view"
import topbar from "../vendor/topbar"

let csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")

// Hooks for LiveView
let Hooks = {}

Hooks.LoadPageContent = {
  mounted() {
    const pageSlug = this.el.dataset.pageSlug
    this.loadStaticContent(pageSlug)
  },

  loadStaticContent(slug) {
    // Map the slugs to the corresponding static HTML files
    const contentFiles = {
      'ablauf-verordnung': '/static/html/ablauf-verordnung.html',
      'hygiene': '/static/html/hygiene.html',
      'pflegeplanung': '/static/html/pflegeplanung.html',
      'neue-klienten': '/static/html/neue-klienten.html',
      'eintritt': '/static/html/eintritt.html',
      'klienten-verua': '/static/html/klienten-verua.html',
      'kontrollbesuch': '/static/html/kontrollbesuch.html',
      'migrationssensitive-palliative-care': '/static/html/migrationssensitive-palliative-care.html',
      'person-profile': '/static/html/person-profile.html',
      'stunden-kuerzung': '/static/html/stunden-kuerzung.html',
      'unterlagen-eintritt': '/static/html/unterlagen-eintritt.html',
      'view-hierarchy': '/static/html/view-hierarchy.html',
      'view-processes': '/static/html/view-processes.html',
      'view-table': '/static/html/view-table.html'
    }

    const filePath = contentFiles[slug]
    if (!filePath) {
      this.el.innerHTML = '<p class="text-gray-500">Content not found for this page.</p>'
      return
    }

    fetch(filePath)
      .then(response => {
        if (!response.ok) {
          throw new Error('Content not found')
        }
        return response.text()
      })
      .then(html => {
        // Extract content from the body tag, excluding scripts and navigation
        const parser = new DOMParser()
        const doc = parser.parseFromString(html, 'text/html')

        // Remove navigation, header, and footer elements
        const elementsToRemove = doc.querySelectorAll('nav, header, footer, .navigation, .header, .footer')
        elementsToRemove.forEach(el => el.remove())

        // Get main content area or fallback to body content
        let content = doc.querySelector('main, .main-content, .content, article')
        if (!content) {
          content = doc.body
        }

        this.el.innerHTML = content.innerHTML

        // Re-apply any styling classes
        this.el.classList.add('prose', 'max-w-none')
      })
      .catch(error => {
        console.error('Error loading page content:', error)
        this.el.innerHTML = '<p class="text-red-500">Failed to load page content. Please try again later.</p>'
      })
  }
}

let liveSocket = new LiveSocket("/live", Socket, {
  longPollFallbackMs: 2500,
  params: {_csrf_token: csrfToken},
  hooks: Hooks
})

// Hook for Department Mappings
Hooks.DepartmentMappings = {
  mounted() {
    this.updateMappingIndices()
  },

  updated() {
    this.updateMappingIndices()
  },

  updateMappingIndices() {
    const mappingItems = this.el.querySelectorAll('.mapping-item')
    mappingItems.forEach((item, index) => {
      item.setAttribute('data-index', index)
      // Update form field names to maintain proper indexing
      const inputs = item.querySelectorAll('input, select')
      inputs.forEach(input => {
        const name = input.getAttribute('name')
        if (name) {
          const newName = name.replace(/\[\d+\]/, `[${index}]`)
          input.setAttribute('name', newName)
        }
      })
    })
  }
}

// Hook for Process Steps
Hooks.ProcessSteps = {
  mounted() {
    this.updateStepIndices()
  },

  updated() {
    this.updateStepIndices()
  },

  updateStepIndices() {
    const stepItems = this.el.querySelectorAll('.step-item')
    stepItems.forEach((item, index) => {
      item.setAttribute('data-index', index)
      // Update step title
      const titleElement = item.querySelector('h4')
      if (titleElement) {
        titleElement.textContent = `Schritt ${index + 1}`
      }
      // Update form field names to maintain proper indexing
      const inputs = item.querySelectorAll('input, select, textarea')
      inputs.forEach(input => {
        const name = input.getAttribute('name')
        if (name) {
          const newName = name.replace(/\[\d+\]/, `[${index}]`)
          input.setAttribute('name', newName)
        }
      })
    })
  }
}

// Show progress bar on live navigation and form submits
topbar.config({barColors: {0: "#29d"}, shadowColor: "rgba(0, 0, 0, .3)"})
window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
window.addEventListener("phx:page-loading-stop", _info => topbar.hide())

// connect if there are any LiveViews on the page
liveSocket.connect()

// expose liveSocket on window for web console debug logs and latency simulation:
// >> liveSocket.enableDebug()
// >> liveSocket.enableLatencySim(1000)  // enabled for duration of browser session
// >> liveSocket.disableLatencySim()
window.liveSocket = liveSocket

