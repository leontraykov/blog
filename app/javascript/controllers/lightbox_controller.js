import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["lightbox", "image", "counter"];
  static values = {
    images: Array,
    currentIndex: { type: Number, default: 0 },
  };

  connect() {
    console.log("Lightbox connected, images:", this.imagesValue.length);
    this.touchStartX = 0;
    this.touchEndX = 0;
  }

  open(event) {
    const index = parseInt(event.currentTarget.dataset.index);
    this.show(index);
  }

  show(index) {
    this.currentIndexValue = index;
    this.updateImage();
    this.lightboxTarget.classList.remove("hidden");
    document.body.style.overflow = "hidden";
  }

  close() {
    this.lightboxTarget.classList.add("hidden");
    document.body.style.overflow = "auto";
  }

  next() {
    this.currentIndexValue =
      (this.currentIndexValue + 1) % this.imagesValue.length;
    this.updateImage();
  }

  previous() {
    this.currentIndexValue =
      this.currentIndexValue === 0
        ? this.imagesValue.length - 1
        : this.currentIndexValue - 1;
    this.updateImage();
  }

  updateImage() {
    this.imageTarget.src = this.imagesValue[this.currentIndexValue];
    if (this.hasCounterTarget) {
      this.counterTarget.textContent = this.currentIndexValue + 1;
    }
    console.log("Updated image index:", this.currentIndexValue);
  }

  handleKeydown(event) {
    if (this.lightboxTarget.classList.contains("hidden")) return;

    if (event.key === "Escape") this.close();
    if (event.key === "ArrowRight") this.next();
    if (event.key === "ArrowLeft") this.previous();
  }

  closeOnBackground(event) {
    if (event.target === event.currentTarget) this.close();
  }

  // Touch события для свайпа
  handleTouchStart(event) {
    this.touchStartX = event.changedTouches[0].screenX;
  }

  handleTouchEnd(event) {
    this.touchEndX = event.changedTouches[0].screenX;
    this.handleSwipe();
  }

  handleSwipe() {
    const swipeThreshold = 50; // минимальное расстояние для свайпа
    const diff = this.touchStartX - this.touchEndX;

    if (Math.abs(diff) > swipeThreshold) {
      if (diff > 0) {
        // свайп влево - следующая картинка
        this.next();
      } else {
        // свайп вправо - предыдущая картинка
        this.previous();
      }
    }
  }
}
