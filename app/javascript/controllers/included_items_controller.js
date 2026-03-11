import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["container", "template"];

  addItem() {
    const template = this.templateTarget.content.cloneNode(true);
    this.containerTarget.appendChild(template);
  }

  removeItem(event) {
    event.currentTarget.closest("[data-item]").remove();
  }
}
