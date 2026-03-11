import { Controller } from "@hotwired/stimulus";
import Sortable from "sortablejs";

export default class extends Controller {
  static values = { reorderUrl: String };

  connect() {
    this.sortable = new Sortable(this.element, {
      animation: 150,
      handle: ".drag-handle",
      onEnd: () => this.reorder(),
    });
  }

  reorder() {
    const attachmentIds = [...this.element.children].map((el) => el.dataset.id);

    fetch(this.reorderUrlValue, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name='csrf-token']")
          .content,
      },
      body: JSON.stringify({ attachment_ids: attachmentIds }),
    }).catch(console.error);
  }
}
