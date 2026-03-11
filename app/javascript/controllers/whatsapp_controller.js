// app/javascript/controllers/whatsapp_controller.js
import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["tooltip"];

  connect() {
    // Показать подсказку через 5 секунд (было 3)
    setTimeout(() => {
      this.showTooltip();
    }, 5000);

    // Скрыть подсказку через 10 секунд (было 8)
    setTimeout(() => {
      this.hideTooltip();
    }, 10000);
  }

  showTooltip() {
    this.tooltipTarget.classList.remove("opacity-0", "scale-0");
    this.tooltipTarget.classList.add("opacity-100", "scale-100");
  }

  hideTooltip() {
    this.tooltipTarget.classList.remove("opacity-100", "scale-100");
    this.tooltipTarget.classList.add("opacity-0", "scale-0");
  }

  click() {
    this.hideTooltip();
  }
}
