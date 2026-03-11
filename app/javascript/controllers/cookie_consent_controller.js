import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    const consent = this.getCookie("cookie_consent")
    if (!consent) {
      this.element.classList.remove("hidden")
    } else if (consent === "accepted") {
      this.loadScripts()
    }
  }

  accept() {
    this.setCookie("cookie_consent", "accepted", 365)
    this.element.classList.add("hidden")
    this.loadScripts()
  }

  decline() {
    this.setCookie("cookie_consent", "declined", 365)
    this.element.classList.add("hidden")
  }

  loadScripts() {
    if (!document.querySelector('script[src*="adsbygoogle"]')) {
      const adsense = document.createElement("script")
      adsense.async = true
      adsense.src = "https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-3967071862166485"
      document.head.appendChild(adsense)
    }
  }

  getCookie(name) {
    const match = document.cookie.match(new RegExp("(^| )" + name + "=([^;]+)"))
    return match ? match[2] : null
  }

  setCookie(name, value, days) {
    const expires = new Date(Date.now() + days * 864e5).toUTCString()
    document.cookie = `${name}=${value}; expires=${expires}; path=/; SameSite=Lax`
  }
}
