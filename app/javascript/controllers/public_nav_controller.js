import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["drawer", "overlay", "toggle", "panel", "firstLink", "header"]
  static classes = ["open", "scrolled"]

  connect() {
    this.handleScroll = this.handleScroll.bind(this)
    this.handleKeydown = this.handleKeydown.bind(this)
    this.handleTurboBefore = this.close.bind(this)

    window.addEventListener("scroll", this.handleScroll, { passive: true })
    document.addEventListener("keydown", this.handleKeydown)
    document.addEventListener("turbo:before-visit", this.handleTurboBefore)

    this.setDrawerInert(true)
    this.drawerTarget.hidden = true
    this.handleScroll()
  }

  disconnect() {
    window.removeEventListener("scroll", this.handleScroll)
    document.removeEventListener("keydown", this.handleKeydown)
    document.removeEventListener("turbo:before-visit", this.handleTurboBefore)
    this.unlockBody()
  }

  toggle() {
    if (this.isOpen()) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    this.drawerTarget.hidden = false
    this.drawerTarget.classList.add(this.openClass)
    this.setDrawerInert(false)
    this.drawerTarget.setAttribute("aria-hidden", "false")
    this.toggleTarget.setAttribute("aria-expanded", "true")
    this.panelTarget.setAttribute("aria-hidden", "false")
    document.body.classList.add("sarah-nav-open")

    requestAnimationFrame(() => {
      if (this.hasFirstLinkTarget) {
        this.firstLinkTarget.focus()
      }
    })
  }

  close() {
    if (!this.isOpen()) return

    this.drawerTarget.classList.remove(this.openClass)
    this.drawerTarget.hidden = true
    this.setDrawerInert(true)
    this.drawerTarget.setAttribute("aria-hidden", "true")
    this.toggleTarget.setAttribute("aria-expanded", "false")
    this.panelTarget.setAttribute("aria-hidden", "true")
    this.unlockBody()
    this.toggleTarget.focus()
  }

  closeOnOverlay(event) {
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }

  handleKeydown(event) {
    if (event.key === "Escape" && this.isOpen()) {
      event.preventDefault()
      this.close()
    }
  }

  handleScroll() {
    const scrolled = window.scrollY > 8
    const header = this.hasHeaderTarget ? this.headerTarget : this.element
    header.classList.toggle(this.scrolledClass, scrolled)
  }

  isOpen() {
    return this.drawerTarget.classList.contains(this.openClass)
  }

  unlockBody() {
    document.body.classList.remove("sarah-nav-open")
  }

  setDrawerInert(inert) {
    if ("inert" in this.drawerTarget) {
      this.drawerTarget.inert = inert
    }
  }
}
